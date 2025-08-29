#!/bin/bash

# Start database if not running
docker-compose up -d db

# Run IEx
docker-compose run --rm little_red_record iex -S mix 