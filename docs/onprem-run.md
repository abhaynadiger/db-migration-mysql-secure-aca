Start: docker compose -f docker/docker-compose.onprem.yml up -d --build



Stop: docker compose -f docker/docker-compose.onprem.yml down



Reset: down -v



App URL: http://localhost:8080



DB host from laptop: 127.0.0.1:3307



DB host from containers: mysql:3306



DB creds you set in compose (petclinic/petclinicpass)

