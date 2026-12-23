schema: lai-dispatch-v1
dispatch_id: BNK-O-20261223-001
state: claimed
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
scope: |
  Zmien wylacznie element <title>bankman</title> w index.html na <title>Bankman – IT Arcade</title>.
acceptance: |
  Sprawdz statycznie tytul i git diff --check; potwierdz ze zmieniono tylko jedna linie index.html. Commit i push na lai/development, raport wspolnym CLI w Issue #39 z claim_id, SHA i wynikami. Issue pozostaje otwarte.
permissions: |
  Tylko index.html na lai/development i standardowy protokol claim/report Bankmana. Bez instalacji zaleznosci, build, wdrozenia, PR, merge, zmian main, codex-control lub innych repozytoriow.
claim_id: OP-CLAIM-20261223T123117Z
claimed_at: '2026-12-23T12:31:17Z'
