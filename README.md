# Staxa Demo — Phoenix + PostgreSQL

A fullstack contact manager application built with **Phoenix 1.7**, **Elixir 1.16**, and **PostgreSQL 16**. This is a demo/starter template for the [Staxa](https://staxa.dev) PaaS platform.

## Tech Stack

- **Framework**: Phoenix 1.7 with HEEx templates
- **Language**: Elixir 1.16 / Erlang OTP 26
- **Database**: PostgreSQL 16 via Ecto
- **HTTP Server**: Bandit
- **Deployment**: Docker (multi-stage build with Mix release)

## Features

- Full CRUD for contacts (name, email, phone, notes)
- Server-rendered HTML with clean, responsive UI
- Form validation (name and email required, email format check)
- Flash messages for success/error feedback
- Health check endpoint (`GET /healthz`) with DB connectivity verification
- 3 sample contacts seeded on first startup
- Automatic migrations on startup

## Local Development

### Prerequisites

- Elixir 1.16+
- Erlang/OTP 26+
- PostgreSQL 16+

### Setup

```bash
# Install dependencies
mix deps.get

# Create database, run migrations, and seed
mix ecto.setup

# Start the server
mix phx.server
```

The app will be available at http://localhost:4000.

## Environment Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `DATABASE_URL` | Yes (prod) | — | PostgreSQL connection string (e.g., `ecto://user:pass@host/db`) |
| `SECRET_KEY_BASE` | Yes (prod) | — | Phoenix secret key (generate with `mix phx.gen.secret`) |
| `PORT` | No | `4000` | HTTP port |
| `PHX_HOST` | No | `localhost` | Hostname for URL generation |
| `POOL_SIZE` | No | `10` | Database connection pool size |

## Docker

### Build

```bash
docker build -t staxa-demo-phoenix-postgres .
```

### Run

```bash
docker run \
  -e DATABASE_URL="ecto://postgres:postgres@host.docker.internal/phoenix_postgres" \
  -e SECRET_KEY_BASE="$(openssl rand -base64 48)" \
  -p 4000:4000 \
  staxa-demo-phoenix-postgres
```

The container automatically runs migrations and seeds on startup.

## Staxa Deployment

This app is designed for deployment on [Staxa](https://staxa.dev). The platform injects `DATABASE_URL` and other environment variables at runtime. The Dockerfile serves as the deployment contract — Staxa's Buildah pipeline builds it and pushes the image to an internal registry.
