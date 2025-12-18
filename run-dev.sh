#!/bin/sh

stop_compose() {
    docker compose down
}
trap stop_compose EXIT

docker compose build
docker compose up -d --wait
docker compose exec -u user -it dev /yocto/init/init-dev.sh
