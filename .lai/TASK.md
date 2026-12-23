schema: lai-dispatch-v1
dispatch_id: BNK-O-20261223-001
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
  Zmien wylacznie element <title>bankman</title> w index.html na <title>Bankman – IT Arcade</title>.
acceptance: |
  Sprawdz statycznie tytul i git diff --check; potwierdz ze zmieniono tylko jedna linie index.html. Commit i push na lai/development, raport wspolnym CLI w Issue #39 z claim_id, SHA i wynikami. Issue pozostaje otwarte.
permissions: |
  Tylko index.html na lai/development i standardowy protokol claim/report Bankmana. Bez instalacji zaleznosci, build, wdrozenia, PR, merge, zmian main, codex-control lub innych repozytoriow.
claim_id: OP-CLAIM-20261223T123117Z
claimed_at: '2026-12-23T12:31:17Z'
report_refs:
  '39':
    state: reported
    status: published
    url: https://github.com/kielak1/bankman-portfolio/issues/39#issuecomment-7992727768
    comment_id: 7992727768
    key: 7e8d3a652fcbc4899d43994db15c35256b49332886c9f98baaad3bf1645605a4
    digest: eadbe32eb91774759dc1a6518b62ef10f8722ea030fc4e3fee47bcc17f0e8661
    published_at: '2026-12-23T12:34:05Z'
    results: |-
      | Check | Result |
      | --- | --- |
      | Static title check | Passed: `<title>Bankman – IT Arcade</title>` |
      | `git diff --check` | Passed |
      | Scope | Passed: only the requested title line in `index.html` changed |
      | Build | Not run; excluded by dispatch permissions |
    note: Committed and pushed to lai/development as b4b7262d6003a7b623e281191254a4daeb5c6c60. Issue remains
      open for owner review.
    commit_sha: b4b7262d6003a7b623e281191254a4daeb5c6c60
    actual_model: openai/gpt-6-luna
report_updated_at: '2026-12-23T12:34:05Z'
note: Committed and pushed to lai/development as b4b7262d6003a7b623e281191254a4daeb5c6c60. Issue remains
  open for owner review.
report_ref: '#39'
reported_at: '2026-12-23T12:34:05Z'
