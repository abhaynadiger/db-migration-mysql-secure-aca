\---



\## 3) `docs/rollback-plan.md` (REQUIRED)

Paste:



```md

\# Rollback Plan (PetClinic DB Cutover)



\## Rollback triggers

Rollback if any of the following occur after cutover:

\- App cannot connect to target Azure MySQL and issue cannot be resolved quickly.

\- Validation shows unacceptable mismatches (rowcount/critical data).

\- User-facing errors spike during smoke tests.



\## Preconditions

\- Source on-prem DB remains intact (no destructive operations).

\- Previous working connection settings are recorded.



\## Rollback steps

1\. Put app in maintenance (optional but recommended).

2\. Revert ACA configuration to previous DB connection:

&#x20;  - Update `SPRING\_DATASOURCE\_URL`, `SPRING\_DATASOURCE\_USERNAME`, and secret reference for password.

3\. Deploy new ACA revision and wait for healthy state.

4\. Smoke test:

&#x20;  - open app URL

&#x20;  - create/read/update an Owner/Pet/Visit

5\. Communicate rollback completion and capture logs.



\## Data considerations

\- If any writes happened on target after cutover, document how they will be handled (manual reconciliation) since offline migration does not provide automatic sync back to source.



\## Evidence

\- Screenshot/log of ACA revision health

\- App logs showing successful DB connection after rollback

