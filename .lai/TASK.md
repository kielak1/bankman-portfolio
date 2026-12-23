schema: lai-dispatch-v1
dispatch_id: BNK-O-20261223-002
state: reported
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
report_refs:
  '39':
    state: reported
    status: published
    url: https://github.com/kielak1/bankman-portfolio/issues/39#issuecomment-7993701873
    comment_id: 7993701873
    key: 3a172a2c2b90875e2ba53231bdd19d3cf0d505b0ba744b6bdb395228c420776d
    digest: 61860571eb7c0210fdca42e95e617a1ae72c4e09b13e70566d9f7ab7e4c5b819
    published_at: '2026-12-23T13:06:39Z'
    results: |-
      Kontrola statyczna tytułu: PASS — <title>Bankman – IT Arcade Game</title> (występuje raz; stary tytuł nie występuje)
      git diff --check: PASS
      Zakres diff: PASS — dokładnie 1 zmieniona linia w index.html
      Commit i push lai/development: PASS — 08ca8dcfd44405d80175e1be7d028fe17a71d0bf
      Build/test suite: pominięte zgodnie z dyspozycją
    note: Wykonano wyłącznie zatwierdzoną zmianę tytułu. Issue pozostaje otwarte do przeglądu właściciela.
    commit_sha: 08ca8dcfd44405d80175e1be7d028fe17a71d0bf
    actual_model: openai/gpt-6-luna
report_updated_at: '2026-12-23T13:06:39Z'
note: Wykonano wyłącznie zatwierdzoną zmianę tytułu. Issue pozostaje otwarte do przeglądu właściciela.
report_ref: '#39'
reported_at: '2026-12-23T13:06:39Z'
