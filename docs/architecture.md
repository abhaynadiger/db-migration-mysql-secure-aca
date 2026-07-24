\# Target Architecture (Secure)



\## Overview

\- Source: Local Docker MySQL (petclinic) + PetClinic container (on-prem simulation)

\- Target: Azure Database for MySQL Flexible Server (Private access)

\- Runtime: Azure Container Apps (VNet integrated)

\- Private DNS: `privatelink.mysql.database.azure.com`

\- Migration execution host: Jumpbox VM inside VNet (required because DB is private)



\## Diagram

```mermaid

graph TD

&#x20; Browser\[User Browser] --> ACA\[Azure Container App: PetClinic (Ingress External)]

&#x20; ACA --> MySQL\_AZ\[Azure MySQL Flexible Server (Private Access)]



&#x20; subgraph AzureVNet\[Azure VNet: vnet-petclinic-secure]

&#x20;   PrivateDNS\[Private DNS Zone<br/>privatelink.mysql.database.azure.com]

&#x20;   Jumpbox\[Jumpbox VM (restore/validation)]

&#x20; end



&#x20; ACA --> PrivateDNS

&#x20; Jumpbox --> PrivateDNS

&#x20; Jumpbox --> MySQL\_AZ



&#x20; subgraph Local\[Local On-Prem Simulation (Docker)]

&#x20;   AppLocal\[PetClinic container] --> MySQLLocal\[MySQL 8 container]

&#x20; end

