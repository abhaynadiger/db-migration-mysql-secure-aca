Azure resource group:

Subscription: Azure subscription 1

Resource group name: rg-petclinic-secure

Region: South India



Resource groups

Intended project RG: rg-petclinic-secure



Note: NetworkWatcherRG is Azure-managed and was accidentally used initially for the ACA environment; corrected steps are documented below.



Networking (VNet/Subnets)

VNet: vnet-petclinic-secure



Address space: 10.10.0.0/16

Subnets:



snet-aca: 10.10.1.0/24

snet-mysql: 10.10.2.0/24

snet-vm: 10.10.3.0/24



Private DNS

Private DNS zone: privatelink.mysql.database.azure.com



VNet link: vnet-petclinic-secure



Azure Database for MySQL Flexible Server

Server name: mysql-petclinic-1



Connectivity: Private access (no public endpoint)



Database created: petclinic



Admin login: mysqladminuser 

MySqladminuser123

Notes: TLS required for client connections (--ssl-mode=REQUIRED)



Azure Container Registry (ACR)

ACR name: 1acrpetclinic

Login server: 1acrpetclinic.azurecr.io

Image pushed: 1acrpetclinic.azurecr.io/petclinic:1.0.0



App configuration (DB connection)

Set the following on the Container App:





Secret:



db-pass:stored in ACA secret, not in git



Environment variables:

SPRING\_DATASOURCE\_URL=jdbc:mysql://mysql-petclinic-1.mysql.database.azure.com:3306/petclinic?useSSL=true\&requireSSL=true

SPRING\_DATASOURCE\_USERNAME=mysqladminuser@mysql-petclinic-1

SPRING\_DATASOURCE\_PASSWORD references secret db-pass



Container App: cae-petclinic-secure in rg-petclinic-secure



Environment used: managedEnvironment-NetworkWatcherR-b9c3 in NetworkWatcherRG (created by mistake); plan to recreate in rg-petclinic-secure



Generate the MySQL dump from local Docker (source)

user petclinic, password petclinicpass



cd C:\\Users\\mailm\\Downloads\\db-migration-mysql-secure-aca

mkdir migration\\mysql\\output -Force



docker exec -i onprem-mysql mysqldump -u petclinic -ppetclinicpass `

&#x20; --no-tablespaces `

&#x20; --single-transaction --routines --triggers --events `

&#x20; petclinic > migration\\mysql\\output\\petclinic\_dump.sql



ls -l migration\\mysql\\output\\petclinic\_dump.sql



Copy dump to jumpbox VM

scp .\\migration\\mysql\\output\\petclinic\_dump.sql azureuser@<JUMPBOX\_PUBLIC\_IP>:/home/azureuser/



ssh from powershell using

&#x20;ssh -i "C:\\Users\\mailm\\Downloads\\vm-jumpbox\_key.pem" azureuser@74.225.24.226



From laptop: copy the file to the VM (scp):

scp -i "C:\\Users\\mailm\\Downloads\\vm-jumpbox\_key.pem" `

&#x20; "C:\\Users\\mailm\\Downloads\\db-migration-mysql-secure-aca\\migration\\mysql\\output\\petclinic\_dump.sql" `

&#x20; azureuser@74.225.24.226:/home/azureuser/



from powershell, to check file is copied

ssh -i "C:\\Users\\mailm\\Downloads\\vm-jumpbox\_key.pem" azureuser@74.225.24.226

ls -lh /home/azureuser/petclinic\_dump.sql





On the VM: restore into Azure MySQL

sudo apt-get update

sudo apt-get install -y mysql-client



mysql --host="mysql-petclinic-1.mysql.database.azure.com" \\

&#x20; --user="mysqladminuser@mysql-petclinic-1" --password --ssl-mode=REQUIRED \\

&#x20; < /home/azureuser/petclinic\_dump.sql



null byte check

$bytes = \[System.IO.File]::ReadAllBytes("C:\\Users\\mailm\\Downloads\\db-migration-mysql-secure-aca\\migration\\mysql\\output\\petclinic\_dump.sql")

($bytes -contains 0)



regenerate dump:

cd C:\\Users\\mailm\\Downloads\\db-migration-mysql-secure-aca



docker exec -i onprem-mysql mysqldump -u petclinic -ppetclinicpass `

&#x20; --no-tablespaces --hex-blob `

&#x20; --single-transaction --routines --triggers --events `

&#x20; --databases petclinic > migration\\mysql\\output\\petclinic\_dump.sql



scp -i "C:\\Users\\mailm\\Downloads\\vm-jumpbox\_key.pem" `

&#x20; "C:\\Users\\mailm\\Downloads\\db-migration-mysql-secure-aca\\migration\\mysql\\output\\petclinic\_dump.sql" `

&#x20; azureuser@74.225.24.226:/home/azureuser/petclinic\_dump.sql



on jumpbox

mysql --host="mysql-petclinic-1.mysql.database.azure.com" \\

&#x20; --user="mysqladminuser" --password --ssl-mode=REQUIRED \\

&#x20; < /home/azureuser/petclinic\_dump.sql





