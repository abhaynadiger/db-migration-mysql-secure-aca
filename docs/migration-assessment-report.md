Migration Assessment Report (On-Prem MySQL → Azure MySQL Flexible Server)

1\. Scope and objective

Objective: Migrate the PetClinic application database from a simulated on-prem MySQL instance (Docker) to an Azure managed database (Azure Database for MySQL Flexible Server) and cut over the application running in Azure Container Apps (ACA) to the new database using secure/private connectivity.





In scope





Source DB: local Docker MySQL (PetClinic schema)

Target DB: Azure Database for MySQL Flexible Server (private access)

Offline migration (dump/restore)

Validation (data + application smoke test)

Cutover + rollback runbook

Out of scope / assumptions

Online migration/CDC (documented only, not implemented)

Large-scale performance tuning beyond baseline checks



2\. Source environment assessment (On-Prem simulation)

Application: Spring PetClinic (Java + MySQL)

Source DB engine/version: MySQL 8.x (Docker image mysql:8.0)

Schema/database name: petclinic

Connectivity (local):

App: http://localhost:8080

MySQL from host: 127.0.0.1:3307 (3307 used due to local MySQL service occupying 3306)

MySQL from containers: mysql:3306



2.1 Database inventory summary

Artifacts generated:

Tables inventory: discovery/output/database\_inventory\_tables.csv

Triggers inventory: discovery/output/database\_inventory\_triggers.csv



Key findings:



Number of tables: 7

Triggers present: No



3\. Target selection (Azure managed database)

Selected target: Azure Database for MySQL Flexible Server





3.1 Rationale

Managed MySQL service reduces operational overhead (patching, backups)

MySQL 8.x compatibility with source

Supports private networking patterns required for secure cutover (VNet + Private DNS)

HA/backups/monitoring supported natively



3.2 Target high-level configuration (planned)

Region: Central India

Connectivity: vnet-petclinic-secure



Network:



VNet: vnet-petclinic-secure

Subnets: ACA subnet, MySQL subnet, VM subnet

Private DNS zone: privatelink.mysql.database.azure.com

Credentials handling:

Password stored as ACA secret (or Key Vault reference if implemented)



4\. Secure connectivity design

Goal: Application in ACA connects to Azure MySQL using private networking.





