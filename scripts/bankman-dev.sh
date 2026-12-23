#!/usr/bin/env bash

# Start Bankman's Vite DEV server from one of two existing local checkouts.
# Intended to run on macOS; it never kills a process it cannot identify.

set -u

PORT=5173
HOST=127.0.0.1
STATE_DIR="${BANKMAN_DEV_STATE_DIR:-$HOME/Library/Caches/bankman-dev}"
LOCK_DIR="${STATE_DIR}.lock"
STATE_PID="$STATE_DIR/pid"
STATE_VARIANT="$STATE_DIR/variant"
STATE_ROOT="$STATE_DIR/root"

fail() {
  printf 'bankman-dev: %s\n' "$*" >&2
  exit 1
}

usage() {
  cat <<'EOF'
Usage:
  scripts/bankman-dev.sh start codex|opencode
  scripts/bankman-dev.sh stop
  scripts/bankman-dev.sh status
  scripts/bankman-dev.sh switch codex|opencode

Set BANKMAN_CODEX_DIR and BANKMAN_OPENCODE_DIR to the two existing checkout
paths before start/switch. The server binds only to 127.0.0.1:5173.
EOF
}

read_value() {
  [ -f "$1" ] || return 1
  IFS= read -r REPLY < "$1"
}

write_value() {
  local path="$1"
  local value="$2"
  local temp="${path}.tmp.$$"
  printf '%s\n' "$value" > "$temp" || return 1
  mv "$temp" "$path"
}

acquire_lock() {
  umask 077
  mkdir -p "$STATE_DIR" || fail "cannot create state directory: $STATE_DIR"
  if ! mkdir "$LOCK_DIR" 2>/dev/null; then
    fail "another command may be running, or a stale lock exists: $LOCK_DIR"
  fi
  trap 'rmdir "$LOCK_DIR" 2>/dev/null || true' EXIT
  trap 'exit 130' HUP INT TERM
}

listener_pids() {
  lsof -nP -t -iTCP:"$PORT" -sTCP:LISTEN 2>/dev/null | sort -u
}

canonical_dir() {
  (cd "$1" 2>/dev/null && pwd -P)
}

process_is_ours() {
  local pid="$1"
  local variant="$2"
  local root="$3"
  local command cwd

  command="$(ps -p "$pid" -o command= 2>/dev/null)" || return 1
  case "$command" in
    *"$root/node_modules/vite/bin/vite.js"*'--host 127.0.0.1 --port 5173 --strictPort'*) ;;
    *) return 1 ;;
  esac

  cwd="$(lsof -a -p "$pid" -d cwd -Fn 2>/dev/null | sed -n 's/^n//p' | head -n 1)"
  [ "$cwd" = "$root" ] || return 1

  # Keep the variant argument explicit in the state and validate it separately.
  case "$variant" in
    codex|opencode) return 0 ;;
    *) return 1 ;;
  esac
}

clear_state() {
  rm -f "$STATE_PID" "$STATE_VARIANT" "$STATE_ROOT"
}

read_state() {
  read_value "$STATE_PID" || return 1
  RUN_PID="$REPLY"
  read_value "$STATE_VARIANT" || return 1
  RUN_VARIANT="$REPLY"
  read_value "$STATE_ROOT" || return 1
  RUN_ROOT="$REPLY"
  case "$RUN_PID" in
    ''|*[!0-9]*) return 1 ;;
  esac
  case "$RUN_VARIANT" in
    codex|opencode) ;;
    *) return 1 ;;
  esac
  [ -n "$RUN_ROOT" ]
}

stop_server() {
  local pids pid

  if ! read_state; then
    pids="$(listener_pids)"
    if [ -n "$pids" ]; then
      fail "port $PORT is occupied by an untracked process (PID(s): $(printf '%s' "$pids" | tr '\n' ' ')); leaving it untouched"
    fi
    clear_state
    printf 'Bankman DEV is not running.\n'
    return 0
  fi

  if ! kill -0 "$RUN_PID" 2>/dev/null; then
    pids="$(listener_pids)"
    if [ -n "$pids" ]; then
      fail "saved PID is stale and port $PORT is occupied by PID(s): $(printf '%s' "$pids" | tr '\n' ' '); leaving them untouched"
    fi
    clear_state
    printf 'Removed stale Bankman DEV state; no process was stopped.\n'
    return 0
  fi

  process_is_ours "$RUN_PID" "$RUN_VARIANT" "$RUN_ROOT" ||
    fail "PID $RUN_PID no longer matches the recorded Bankman Vite process; leaving it untouched"

  pids="$(listener_pids)"
  for pid in $pids; do
    [ "$pid" = "$RUN_PID" ] ||
      fail "port $PORT also has untracked listener PID $pid; leaving all processes untouched"
  done

  process_is_ours "$RUN_PID" "$RUN_VARIANT" "$RUN_ROOT" ||
    fail "PID $RUN_PID changed identity before stop; leaving it untouched"
  kill -TERM "$RUN_PID" 2>/dev/null ||
    fail "could not signal recorded Bankman process PID $RUN_PID"

  for _ in 1 2 3 4 5 6 7 8 9 10; do
    if ! kill -0 "$RUN_PID" 2>/dev/null; then
      pids="$(listener_pids)"
      clear_state
      [ -z "$pids" ] ||
        fail "Bankman DEV stopped, but port $PORT is now occupied by PID(s): $(printf '%s' "$pids" | tr '\n' ' '); leaving them untouched"
      printf 'Stopped Bankman DEV (%s, PID %s).\n' "$RUN_VARIANT" "$RUN_PID"
      return 0
    fi
    sleep 1
  done

  process_is_ours "$RUN_PID" "$RUN_VARIANT" "$RUN_ROOT" ||
    fail "PID $RUN_PID changed identity while stopping; state retained"
  fail "Bankman DEV PID $RUN_PID did not stop after SIGTERM; no force-kill attempted"
}

start_server() {
  local variant="$1"
  local codex_root opencode_root root node_bin npm_bin expected_node expected_npm actual_node actual_npm vite_entry pid response pids

  [ -n "${BANKMAN_CODEX_DIR:-}" ] || fail "set BANKMAN_CODEX_DIR to the existing Codex checkout on this Mac"
  [ -n "${BANKMAN_OPENCODE_DIR:-}" ] || fail "set BANKMAN_OPENCODE_DIR to the existing OpenCode checkout on this Mac"
  [ -d "$BANKMAN_CODEX_DIR" ] || fail "Codex checkout does not exist or is not readable: $BANKMAN_CODEX_DIR"
  [ -d "$BANKMAN_OPENCODE_DIR" ] || fail "OpenCode checkout does not exist or is not readable: $BANKMAN_OPENCODE_DIR"
  codex_root="$(canonical_dir "$BANKMAN_CODEX_DIR")" || fail "cannot resolve Codex checkout path"
  opencode_root="$(canonical_dir "$BANKMAN_OPENCODE_DIR")" || fail "cannot resolve OpenCode checkout path"
  [ "$codex_root" != "$opencode_root" ] || fail "Codex and OpenCode must use separate existing checkouts"
  if [ "$variant" = "codex" ]; then root="$codex_root"; else root="$opencode_root"; fi
  [ -f "$root/package.json" ] || fail "not a Bankman project checkout: $root"

  command -v node >/dev/null 2>&1 || fail "Node.js is required on this Mac"
  command -v npm >/dev/null 2>&1 || fail "npm is required on this Mac (run npm ci in each checkout)"
  command -v lsof >/dev/null 2>&1 || fail "lsof is required to check port/process ownership"
  command -v curl >/dev/null 2>&1 || fail "curl is required to verify the local endpoint"
  command -v ps >/dev/null 2>&1 || fail "ps is required to verify process identity"

  node_bin="$(command -v node)"
  npm_bin="$(command -v npm)"
  expected_node="$(tr -d '\r\n' < "$root/.nvmrc")"
  expected_npm="$(sed -n 's/.*"packageManager":[[:space:]]*"npm@\([^"]*\)".*/\1/p' "$root/package.json")"
  actual_node="$("$node_bin" --version 2>/dev/null)" || fail "cannot run Node.js from PATH"
  actual_npm="$("$npm_bin" --version 2>/dev/null)" || fail "cannot run npm from PATH"
  [ "$actual_node" = "v$expected_node" ] ||
    fail "Node.js $actual_node is active; this checkout requires v$expected_node (.nvmrc)"
  [ -n "$expected_npm" ] && [ "$actual_npm" = "$expected_npm" ] ||
    fail "npm $actual_npm is active; this checkout requires npm $expected_npm (package.json)"
  vite_entry="$root/node_modules/vite/bin/vite.js"
  [ -f "$vite_entry" ] || fail "Vite is not installed in $root; run 'npm ci' there first"

  if read_state; then
    if kill -0 "$RUN_PID" 2>/dev/null && process_is_ours "$RUN_PID" "$RUN_VARIANT" "$RUN_ROOT"; then
      if [ "$RUN_VARIANT" = "$variant" ] && [ "$RUN_ROOT" = "$root" ]; then
        pids="$(listener_pids)"
        [ "$pids" = "$RUN_PID" ] ||
          fail "saved Vite process does not exclusively own port $PORT; leaving it untouched"
        response="$(curl -fsS --max-time 2 "http://$HOST:$PORT/" 2>/dev/null || true)"
        printf '%s' "$response" | grep -Fq 'Bankman – IT Arcade Game' ||
          fail "saved server is not returning the expected Bankman page"
        printf 'Bankman DEV already runs (%s) at http://%s:%s\n' "$variant" "$HOST" "$PORT"
        return 0
      fi
      fail "Bankman DEV is already running from $RUN_VARIANT; use 'switch $variant'"
    fi
    pids="$(listener_pids)"
    [ -z "$pids" ] || fail "saved process state is stale but port $PORT is occupied by PID(s): $(printf '%s' "$pids" | tr '\n' ' '); leaving them untouched"
    clear_state
  fi

  pids="$(listener_pids)"
  [ -z "$pids" ] ||
    fail "port $PORT is occupied by PID(s): $(printf '%s' "$pids" | tr '\n' ' '); refusing to stop or replace them"

  (
    cd "$root" || exit 1
    exec "$node_bin" "$vite_entry" --host "$HOST" --port "$PORT" --strictPort
  ) > "$STATE_DIR/$variant.log" 2>&1 < /dev/null &
  pid=$!

  write_value "$STATE_PID" "$pid" &&
    write_value "$STATE_VARIANT" "$variant" &&
    write_value "$STATE_ROOT" "$root" ||
      fail "could not record server ownership; server PID $pid was not stopped"

  for _ in 1 2 3 4 5 6 7 8 9 10; do
    if ! kill -0 "$pid" 2>/dev/null; then
      pids="$(listener_pids)"
      if [ -z "$pids" ]; then clear_state; fi
      fail "Vite exited before becoming ready; see $STATE_DIR/$variant.log"
    fi
    if process_is_ours "$pid" "$variant" "$root"; then
      response="$(curl -fsS --max-time 2 "http://$HOST:$PORT/" 2>/dev/null || true)"
      if printf '%s' "$response" | grep -Fq 'Bankman – IT Arcade Game'; then
        printf 'Bankman DEV (%s) ready: http://%s:%s — title verified.\n' "$variant" "$HOST" "$PORT"
        return 0
      fi
    fi
    sleep 1
  done

  fail "server did not pass process and page-title checks; state retained for safe cleanup"
}

main() {
  local action="${1:-}"
  local variant="${2:-}"

  case "$action" in
    start|switch)
      [ "$#" -eq 2 ] || { usage >&2; exit 2; }
      case "$variant" in codex|opencode) ;; *) usage >&2; exit 2 ;; esac
      ;;
    stop|status)
      [ "$#" -eq 1 ] || { usage >&2; exit 2; }
      ;;
    *) usage >&2; exit 2 ;;
  esac

  command -v lsof >/dev/null 2>&1 || fail "lsof is required to check port/process ownership"
  acquire_lock

  case "$action" in
    start) start_server "$variant" ;;
    switch)
      stop_server
      start_server "$variant"
      ;;
    stop) stop_server ;;
    status)
      if ! read_state; then
        pids="$(listener_pids)"
        if [ -n "$pids" ]; then
          printf 'Port %s is occupied by untracked PID(s): %s\n' "$PORT" "$(printf '%s' "$pids" | tr '\n' ' ')"
          exit 1
        fi
        printf 'Bankman DEV is not running.\n'
        return 0
      fi
      if kill -0 "$RUN_PID" 2>/dev/null && process_is_ours "$RUN_PID" "$RUN_VARIANT" "$RUN_ROOT"; then
        pids="$(listener_pids)"
        [ "$pids" = "$RUN_PID" ] ||
          fail "saved Vite process does not exclusively own port $PORT; no process was changed"
        response="$(curl -fsS --max-time 2 "http://$HOST:$PORT/" 2>/dev/null || true)"
        printf '%s' "$response" | grep -Fq 'Bankman – IT Arcade Game' ||
          fail "saved server is not returning the expected Bankman page"
        printf 'Bankman DEV runs (%s, PID %s, %s) at http://%s:%s\n' "$RUN_VARIANT" "$RUN_PID" "$RUN_ROOT" "$HOST" "$PORT"
      else
        fail "saved state does not match a live Bankman Vite process; no process was changed"
      fi
      ;;
  esac
}

main "$@"
