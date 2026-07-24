Hypercare Checklist (Post-Cutover)

Time window

First 1–2 hours after cutover (or as agreed)



Monitoring / checks

ACA logs: DB connection errors, timeouts, 5xx spikes



MySQL metrics: CPU, connections, storage, query performance



App health endpoint / UI smoke tests



Latency observed from UI flows (create owner/pet/visit)



Validation spot checks

Row counts match expected baseline



Create a new Owner/Pet/Visit and verify persistence



Review a few key pages in the UI



Backup and restore readiness

Confirm MySQL backups are enabled (default) and retention is set



Document restore approach (point-in-time restore) for production

