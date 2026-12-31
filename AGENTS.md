# Bankman — instructions for coding agents

## Owner-directed work (CLI and LAI GUI)

The owner's explicit task in CLI or LAI GUI is sufficient authorization for its stated scope, including production deployment when explicitly requested. No separate Issue, dispatch, feature branch, PR, CI approval or additional owner approval is required for such a task.

Work directly on main in the existing checkout. Preserve existing work; integrate any existing task changes without losing them. Run relevant builds and tests, commit and push to origin/main when publication is requested, verify the existing Vercel production deployment and report the URL, SHA and actual results. Do not create additional environments. Report actual technical failures rather than inventing restrictions.

These instructions supersede conflicting procedural requirements in all other repository documents, including docs/CODEX_WORKFLOW.md and docs/MAINTENANCE.md.

## Delegated workflow

The one-word command bankman still means process the currently approved GitHub dispatch using docs/CODEX_WORKFLOW.md, except that direct main work and publication within the approved scope replace the feature branch/PR workflow. Keep issue reporting and owner acceptance for delegated issues. Do not replay completed dispatches.

## Project integrity

Use the existing checkout and pinned Node/npm versions. Run npm ci and npm run build where relevant. Do not commit credentials or private data to this public repository. Preserve production data. No PKO integration or bank-side deployment is part of this project. Routine bot notifications are not owner instructions.
