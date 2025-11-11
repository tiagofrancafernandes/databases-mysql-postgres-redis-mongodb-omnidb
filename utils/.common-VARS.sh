#!/usr/bin/env bash

export DEV_DB_VERBOSE_MODE="${DEV_DB_VERBOSE_MODE:-$VERBOSE_MODE}"

export CURRENT_DIR=$(dirname $(readlink -f "$0"))
export CURRENT_FILE=$(basename "$0")
export BASE_DIR=$(realpath "${CURRENT_DIR}/../")
export DOCKER_PROJECT_BASE_DIR=${DOCKER_PROJECT_BASE_DIR:-"${BASE_DIR}"}
export ENV_FILE_PATH="${PROJECT_DIR}/.env"

if [ -f $ENV_FILE_PATH ]; then
    . $ENV_FILE_PATH
fi

export REDIS_PORT="${REDIS_PORT:-1020}"

export POSTGRES_PORT="${POSTGRES_PORT:-1010}"
export REDIS_PORT="${REDIS_PORT:-1020}"
export MONGO_PORT="${MONGO_PORT:-1030}"
export OMNIDB_PORT="${OMNIDB_PORT:-1040}"
export PGADMIN_PORT="${PGADMIN_PORT:-1050}"
export MYSQL_DB_PORT="${MYSQL_DB_PORT:-1070}"
export MAILHOG_SMTP_PORT="${MAILHOG_SMTP_PORT:-1025}"

#export DEFAULT_SERVICE="redis pg mysql mongodb mailhog php"
# export DEFAULT_SERVICE="redis pg mysql mailpit minio1"
export DEFAULT_SERVICE="redis pg mysql mailpit minio1 mariadb"
