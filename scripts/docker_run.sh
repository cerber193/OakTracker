#!/bin/bash
IMAGE="my-postgres"
CONTAINER="postgres-oak"
if docker ps -a --format '{{.Names}}' | grep -q "$CONTAINER"; then
    echo " Контейнер $CONTAINER уже существует"
    echo "   docker start $CONTAINER — чтобы запустить"
    echo "   docker rm -f $CONTAINER — чтобы удалить"
    exit 1
fi
docker run -d \
--name "$CONTAINER" \
-p 5432:5432 \
"$IMAGE"
if [ $? -eq 0 ]; then
    echo "docker $CONTAINER create"
else
    echo "Error"
    exit 1
fi