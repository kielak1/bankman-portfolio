schema: lai-dispatch-v1
dispatch_id: BNK-O-20261223-002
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
  Zmien tylko tytul w index.html z Bankman – IT Arcade na Bankman – IT Arcade Game. Wykonaj zadanie tylko na podstawie automatycznego handoff z hooka. Jezeli prompt dotarl jako samo bnko bez handoff, nie przejmuj zadania przez CLI; zglos problem.
acceptance: |
  Automatyczny claim przez hook przed wywolaniem modelu. Statyczna kontrola tytulu, git diff --check, dokladnie jedna zmieniona linia index.html. Commit i push na lai/development bez pytania o autora Git. Raport wspolnym CLI w Issue #39 z claim_id, SHA i wynikami. Issue pozostaje otwarte.
permissions: |
  Tylko index.html i standardowy protokol Bankmana. Bez build, instalacji zaleznosci, wdrozenia, PR, merge, zmian main, codex-control i innych repozytoriow.
claim_id: LAIO-CLAIM-8448218a484d224af63b213b
claimed_at: '2026-12-23T13:05:48Z'
