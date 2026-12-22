#!/bin/bash
# Homework 3: database + Strapi app + pgAdmin
set -e
cd "$(dirname "$0")"
source ./homework3.env

docker run -d --name 69-ced-db -p 54321:5432 \
  -e POSTGRES_DB="$DB_NAME" -e POSTGRES_USER="$DB_USER" -e POSTGRES_PASSWORD="$DB_PASSWORD" \
  postgres
until docker exec 69-ced-db pg_isready -h 127.0.0.1 -U "$DB_USER"; do sleep 1; done

docker run -d --name 69-ced-app -p 8080:1337 \
  -e DATABASE_CLIENT=postgres -e DATABASE_NAME="$DB_NAME" \
  -e DATABASE_HOST=host.docker.internal -e DATABASE_PORT=54321 \
  -e DATABASE_USERNAME="$DB_USER" -e DATABASE_PASSWORD="$DB_PASSWORD" \
  prawee/strapi

docker run -d --name 69-ced-admin -p 9090:80 -p 4433:443 \
  -e PGADMIN_DEFAULT_EMAIL="$PGADMIN_EMAIL" -e PGADMIN_DEFAULT_PASSWORD="$PGADMIN_PASSWORD" \
  dpage/pgadmin4
