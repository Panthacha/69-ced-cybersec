# Homework 3

Database, application and database admin running with Docker.

| Container | Image | URL / Port |
|---|---|---|
| `69-ced-db` | `postgres` | `localhost:54321` |
| `69-ced-app` | `prawee/strapi` | http://localhost:8080/admin |
| `69-ced-admin` | `dpage/pgadmin4` | http://localhost:9090 |

## Run

```bash
cp homework3.env.example homework3.env   # then set your own passwords
./run.sh
```

`homework3.env` holds the passwords and is not committed.

Then open http://localhost:8080/admin and register the first admin account.

## Start again later

```bash
docker start 69-ced-db 69-ced-app 69-ced-admin
```

## Connect pgAdmin to the database

- Host: `host.docker.internal`
- Port: `54321`
- Username / Database: `DB_USER` / `DB_NAME` from `homework3.env`
