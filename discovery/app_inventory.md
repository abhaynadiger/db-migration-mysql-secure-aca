Application Inventory (PetClinic)

1\. Application source

App name: Spring PetClinic (Java + MySQL)



Local path in this submission repo: apps/petclinic



Upstream repo URL: https://github.com/Azure-Samples/spring-petclinic-java-mysql



Commit used: 76beed0c726e0897ea7668e3055acc77534c0a0f



2\. Runtime / technology

Language/runtime: Java (Spring Boot)



Build tool: Gradle + Maven wrappers present (gradlew, mvnw)



Containerization: Dockerfile used at apps/petclinic/Dockerfile



3\. Exposed ports / entrypoints

Application port inside container: 8080



Local access (on-prem docker compose): http://localhost:8080



Container name/service name in compose: petclinic (or onprem-petclinic)



4\. Database connectivity (how app connects to MySQL)

4.1 Connection mechanism

DB type: MySQL



Configuration method: Environment variables (Spring Boot datasource)



SPRING\_DATASOURCE\_URL



SPRING\_DATASOURCE\_USERNAME



SPRING\_DATASOURCE\_PASSWORD



4.2 Values used in local on-prem simulation

(From docker/docker-compose.onprem.yml)





SPRING\_DATASOURCE\_URL: jdbc:mysql://mysql:3306/petclinicuseSSL=false\&allowPublicKeyRetrieval=true



SPRING\_DATASOURCE\_USERNAME: petclinic



SPRING\_DATASOURCE\_PASSWORD:



MySQL service hostname (inside docker network): mysql



MySQL port (inside docker network): 3306



MySQL port on host (Windows): 3307 (chosen to avoid conflict with local MySQL on 3306)



4.3 Values planned for Azure deployment

Target DB: Azure Database for MySQL Flexible Server



Expected env vars on Azure Container Apps:



SPRING\_DATASOURCE\_URL: jdbc:mysql://\&#60;mysql\_server\&#62;.mysql.database.azure.com:3306/petclinic?useSSL=true\&requireSSL=true



SPRING\_DATASOURCE\_USERNAME: --;mysql\_server;

SPRING\_DATASOURCE\_PASSWORD: stored as ACA secret / Key Vault reference



5\. DB initialization / schema migrations / seed data

5.1 Where schema/data is defined in the repo



Candidate locations searched:



apps/petclinic/src/main/resources/



apps/petclinic/src/main/resources/db/



apps/petclinic/src/main/resources/schema.sql



apps/petclinic/src/main/resources/data.sql



5.2 Migration framework

Flyway present? No (evidence: build.gradle/pom.xml dependency, or spring.flyway.\* properties)

Liquibase present? No





mailm@LAPTOP-6CGGLIRF MINGW64 \~/Downloads/db-migration-mysql-secure-aca/apps/petclinic (main)

$ grep -Rni "flyway" build.gradle settings.gradle gradle\* pom.xml 2>/dev/null



mailm@LAPTOP-6CGGLIRF MINGW64 \~/Downloads/db-migration-mysql-secure-aca/apps/petclinic (main)

$ grep -Rni "liquibase" build.gradle settings.gradle gradle\* pom.xml 2>/dev/null





5.3 How the DB gets created locally

In local docker compose, MySQL database is created by container env vars:



MYSQL\_DATABASE=petclinic



MYSQL\_USER=petclinic



MYSQL\_PASSWORD=



6\. App-to-DB dependency notes (migration relevant)

Expected DB objects used by app: tables, indexes, constraints (confirm via DB inventory in discovery/mysql\_inventory.sql)



Potential migration concerns:



MySQL version compatibility (local: MySQL 8.0 image; target: Azure MySQL 8.0)



Collation/charset differences (to verify during validation)



Privileges: app should use least-privilege DB user (not root)

