schema: lai-dispatch-v1
dispatch_id: BNK-O-20261223-004
state: approved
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
  Wdroz na produkcje zaakceptowana zmiane BNK-001/002: tytul Bankman – IT Arcade Game. Wlasciciel zatwierdzil lokalny DEV i wyrazil zgode na wdrozenie PROD. Sprawdz aktualny main i roznice; przenies tylko zaakceptowana zmiane aplikacyjna na galaz wydaniowa od aktualnego main, bez dokumentacji LAI i bez nadpisywania innych zmian. Uzyj istniejacego chronionego workflow PR/CI/Vercel.
acceptance: |
  Sprawdz npm ci, build i odpowiednie testy oraz CI. Utworz PR, sprawdz jego diff i wymagane kontrole. Po spelnieniu wymaganych warunkow wykonaj autoryzowany merge i zweryfikuj rzeczywisty deployment produkcyjny Vercel, adres, HTTP i tytul. Raport Issue #39: PR, SHA main, status CI i deploymentu, URL PROD oraz wynik weryfikacji. Jesli wymagane kontrole, uprawnienia lub deployment blokuja wydanie, raportuj rzeczywisty stan bez obchodzenia blokad. Issue pozostaje otwarte.
permissions: |
  Wyjatkowo dozwolone utworzenie galezi wydaniowej, PR do main, merge po wymaganych kontrolach i standardowy deployment Vercel dla tej jednej zaakceptowanej zmiany. Bez bezposredniego push do main, omijania ochrony, zmian konfiguracji CI/Vercel, sekretow, danych produkcyjnych, zaleznosci, innych funkcji, codex-control lub innych uslug. Nie wdrazaj niezaleznych zmian. Zglos istniejace ostrzezenia npm audit i respektuj obowiazujace bramki wydania.
