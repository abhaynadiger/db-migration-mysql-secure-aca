\## Purpose

Run a local "on-prem" simulation of the PetClinic monolith application backed by MySQL using Docker Compose.

This environment is used as the \*\*source\*\* database for the migration to Azure MySQL.





\## Prerequisites

\- Windows 64-bit

\- Docker Desktop (Linux containers) running

\- Git Bash / PowerShell

\- MySQL client tools installed (`mysql`, `mysqldump`)



\---



\## Repo layout

\- PetClinic app code: `apps/petclinic`

\- On-prem compose file: `docker/docker-compose.onprem.yml`

\- MySQL init scripts (ordered): `docker/mysql-init/`

&#x20; - `01-schema.sql`

&#x20; - `02-data.sql`

&#x20; - `03-user.sql.disabled` (disabled; see notes)



\## Start the on-prem stack

From repo root:



```bash

docker compose -f docker/docker-compose.onprem.yml up -d --build



PS C:\\Users\\mailm\\Downloads\\db-migration-mysql-secure-aca> docker ps

CONTAINER ID   IMAGE              COMMAND                  CREATED         STATUS                   PORTS                                         NAMES

5697c5512cfa   docker-petclinic   "java -jar /app/app.…"   9 minutes ago   Up 8 minutes             0.0.0.0:8080->8080/tcp, \[::]:8080->8080/tcp   onprem-petclinic

43c2504707d6   mysql:8.0          "docker-entrypoint.s…"   9 minutes ago   Up 9 minutes (healthy)   0.0.0.0:3307->3306/tcp, \[::]:3307->3306/tcp   onprem-mysql





Stop the stack

docker compose -f docker/docker-compose.onprem.yml down



clean DB and to re-run init scripts:

docker compose -f docker/docker-compose.onprem.yml down -v

docker compose -f docker/docker-compose.onprem.yml up -d --build



Application access

App URL: http://localhost:8080





Database access (MySQL)

Connection details

DB name: petclinic

DB host/port from laptop: 127.0.0.1:3307

Note: host port is 3307 because local Windows MySQL service uses 3306

DB host/port from containers: mysql:3306

App DB user: petclinic

App DB pasword: ---(stored in docker-compose env for local only)



Verify tables exist

mysql -h 127.0.0.1 -P 3307 -u petclinic -p -e "SHOW TABLES FROM petclinic;"



B initialization mechanism (important)

MySQL schema and seed data are initialized using Docker entrypoint init scripts mounted to:

/docker-entrypoint-initdb.d





Implementation:

docker/mysql-init/01-schema.sql (creates tables)

docker/mysql-init/02-data.sql (seed/reference data)

docker/mysql-init/03-user.sql is disabled because it fails on MySQL 8.x with syntax error near IDENTIFIED BY \*\*\*

The DB user is created via MySQL container environment variables:



MYSQL\_USER=petclinic

MYSQL\_PASSWORD=\*\*\*



