#!/bin/bash

if [[ "$1" != "localhost" && "$1" != "dev" && "$1" != "prod" ]]; then
    echo "Unknown environment '$1', specify 'localhost', 'dev', or 'prod'"
else
    if [[ "$2" != "start" && "$2" != "stop" ]]; then
        echo "Unknown command '$2', specify 'start' or 'stop' as the second argument"
    else
        script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
        env_file="$script_dir/.env"

        if [ ! -f "$env_file" ]; then
            echo "Error: .env file not found at $env_file"
            exit 1
        fi

        if [ "$2" = "start" ]; then
            ENV="$1" docker compose -p "hubmap-neo4j-docker-$1" -f "$script_dir/docker-compose.yml" --env-file "$env_file" up -d
        elif [ "$2" = "stop" ]; then
            ENV="$1" docker compose -p "hubmap-neo4j-docker-$1" -f "$script_dir/docker-compose.yml" --env-file "$env_file" stop
        fi
    fi
fi