\# Cutover Runbook — PetClinic MySQL (On-Prem Docker → Azure MySQL Flexible Server, Secure)



\## 1. Purpose

Cut over the PetClinic application from the source “on-prem” MySQL (local Docker) to the target Azure Database for MySQL Flexible Server using an \*\*offline dump/restore\*\* approach and \*\*private connectivity\*\*.



\## 2. Preconditions / Assumptions

\- Source environment (local):

&#x20; - PetClinic UI reachable at: http://localhost:8080

&#x20; - Source MySQL reachable from host at: 127.0.0.1:3307

&#x20; - Source schema/database: `petclinic`

\- Target environment (Azure):

&#x20; - Azure Database for MySQL Flexible Server deployed with \*\*Private access\*\* (no public endpoint)

&#x20; - Private DNS zone `privatelink.mysql.database.azure.com` linked to the VNet

&#x20; - Azure Container Apps environment is VNet-integrated and can resolve the MySQL private FQDN

&#x20; - A jumpbox VM exists in the VNet (used to restore/validate because target DB is private)

\- Tools available:

&#x20; - On laptop: `mysqldump`, `mysql`, `scp/ssh`

&#x20; - On jumpbox VM: `mysql` client installed



\## 3. Variables (fill in before executing)

\### 3.1 Source (local docker MySQL)

\- SRC\_HOST=127.0.0.1

\- SRC\_PORT=3307

\- SRC\_DB=petclinic

\- SRC\_USER=petclinic

\- SRC\_PASSWORD=<redacted>



\### 3.2 Target (Azure MySQL)

\- TGT\_FQDN=<mysql\_server\_name>.mysql.database.azure.com

\- TGT\_DB=petclinic

\- TGT\_USER=<admin\_or\_app\_user>@<mysql\_server\_name>

\- TGT\_PASSWORD=<redacted>

\- SSL\_MODE=REQUIRED



\### 3.3 Jumpbox

\- JUMPBOX\_USER=<azureuser>

\- JUMPBOX\_PUBLIC\_IP=<x.x.x.x>



\## 4. Cutover Plan (Offline)



\### 4.1 Pre-cutover checks

1\. Confirm source app is healthy:

&#x20;  - Open http://localhost:8080

&#x20;  - Verify basic read operations work.

2\. Confirm source DB connectivity:

&#x20;  ```bash

&#x20;  mysql -h $SRC\_HOST -P $SRC\_PORT -u $SRC\_USER -p -e "SHOW TABLES FROM $SRC\_DB;"

