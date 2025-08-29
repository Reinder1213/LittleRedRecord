# Dockerfile
FROM hexpm/elixir:1.16.1-erlang-26.2.2-alpine-3.18.6 AS build

# install build dependencies
RUN apk add --no-cache build-base git npm python3

# prepare build dir
WORKDIR /app

# install hex + rebar
RUN mix local.hex --force && mix local.rebar --force

# set build ENV
ENV MIX_ENV=prod

# install deps
COPY mix.exs mix.lock ./
COPY config config
RUN mix deps.get --only prod
RUN mix deps.compile

# build assets if present
COPY priv priv
COPY lib lib
RUN mix compile

# release
RUN mix release

# final stage
FROM alpine:3.18.6 AS app
RUN apk add --no-cache libstdc++ openssl ncurses-libs

WORKDIR /app

COPY --from=build /app/_build/prod/rel/little_red_record ./
ENV REPLACE_OS_VARS=true
CMD ["bin/little_red_record", "start"]