FROM hexpm/elixir:1.16.1-erlang-26.2.2-alpine-3.18.6 AS build

RUN apk add --no-cache build-base npm git inotify-tools openssl postgresql-client

ENV MIX_ENV=dev

RUN mix local.hex --force && \
  mix local.rebar --force

WORKDIR /app
COPY . .

RUN mix deps.get