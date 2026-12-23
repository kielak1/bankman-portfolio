schema: lai-dispatch-v1
dispatch_id: BNK-O-20261223-003
state: blocked
owner_approved: true
executor: opencode
executor_host: lai-agent
model: openai/gpt-6-luna
target_host: lai-agent
repository: kielak1/bankman-portfolio
base_branch: lai/development
control_branch: lai-control
control_path: .lai/TASK.md
command: bnko
issues:
- 39
approved_at: '2026-12-23'
scope: "Przygotuj jedno wspolne lokalne DEV Bankmana dla Codex i OpenCode, adres Mac Studio http://localhost:5173.\
  \ Zachowaj oddzielne checkouty i galezie. Rozpoznaj istniejace srodowisko, przygotuj minimalny skrypt\
  \ start/stop/status/switch codex|opencode oraz krotka instrukcje. Bez recznego kopiowania plikow, merge\
  \ i AI przy przelaczaniu. Uzyj istniejacych narzedzi Node/npm i Lima, bez nowej infrastruktury. Skrypt\
  \ moze byc uruchamiany na Macu przez wlasciciela; jesli z VM nie masz dostepu do hosta, nie obchodz\
  \ tego ograniczenia, podaj dokladne polecenie instalacji i testu na Macu. Nie zakladaj dostepu do checkoutu\
  \ Codexa z VM. \n"
acceptance: |
  Jeden lokalny endpoint 127.0.0.1:5173 na Macu, wybor wersji Codex/OpenCode, brak jednoczesnych serwerow DEV na tym endpointcie. Sprawdz wolny port i tozsamosc procesu przed zatrzymaniem; nie zatrzymuj obcych uslug. Przetestuj oba warianty w zakresie rzeczywistego dostepu, w tym tytul wersji OpenCode Bankman – IT Arcade Game. Rozroznij testy wykonane od wymagajacych wlasciciela na Macu. Raport w Issue #39 ze SHA, wynikami i poleceniami. Issue otwarte.
permissions: |
  Tylko minimalne skrypty DEV i dokumentacja Bankmana, commit/push lai/development, instalacja zaleznosci projektu w razie potrzeby i lokalne testy. Bez zmian kodu aplikacji, produkcji, Cloudflare, Vercel deployment, main, codex-control, checkoutu Codexa, wspolnego mechanizmu LAI, konfiguracji modeli, innych uslug i VM. Bez PR i merge. Nie rozszerzaj zakresu; jesli brakuje dostepu do Maca, zakoncz z instrukcja i jawnym ograniczeniem.
claim_id: LAIO-CLAIM-dad056fc4d9370bf7ef0a9f8
claimed_at: '2026-12-23T14:06:45Z'

note: 'Odrzucone przez wlasciciela; skrypt i dokumentacja usuniete, diff wzgledem BNK-002 pusty. Nie wznawiac. Raport: https://github.com/kielak1/bankman-portfolio/issues/39#issuecomment-7995705295'
