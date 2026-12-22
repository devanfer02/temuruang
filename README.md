# temuruang

Web platform for searching and booking event spaces.

| Folder | What it is | Was |
|---|---|---|
| `api/` | ASP.NET Core web service, PostgreSQL | `temuruang-be` |
| `web/` | Vite + React + Tailwind frontend | `temuruang-fe` |

Both old repos are archived. Their full commit history lives here.

## Run locally

Needs .NET SDK, Bun and Docker.

```sh
make setup   # install deps, create the web env file
make dev     # postgres + api (:5000) + web (:3000), Ctrl-C stops all
```

The api applies EF Core migrations when it starts. If a local Postgres already uses port 5432, run `make dev DB_PORT=55432`. `make db-down` stops the dev database.

`make help` lists every target. Each folder keeps its own `Makefile`, `Dockerfile` and `docker-compose.yml` for deploys.
