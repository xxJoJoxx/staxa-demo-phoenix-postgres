# Stage 1: Build
FROM elixir:1.16-slim AS builder

RUN apt-get update -y && apt-get install -y build-essential git && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN mix local.hex --force && mix local.rebar --force

ENV MIX_ENV=prod

# Install dependencies
COPY mix.exs ./
RUN mix deps.get --only prod && mix deps.compile

# Copy application code
COPY config config
COPY lib lib
COPY priv priv
COPY rel rel
COPY .formatter.exs ./

# Compile and build release
RUN mix compile
RUN mix phx.digest
RUN mix release

# Stage 2: Runtime
FROM debian:bookworm-slim AS runtime

RUN apt-get update -y && \
    apt-get install -y libstdc++6 openssl libncurses5 locales ca-certificates curl && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

RUN sed -i '/en_US.UTF-8/s/^# //g' /etc/locale.gen && locale-gen
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

WORKDIR /app

RUN groupadd --system appuser && useradd --system --gid appuser appuser

COPY --from=builder --chown=appuser:appuser /app/_build/prod/rel/staxa_demo ./

# Copy entrypoint
COPY --chown=appuser:appuser entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

USER appuser

ENV PHX_SERVER=true
ENV PORT=4000

ENTRYPOINT ["/app/entrypoint.sh"]
