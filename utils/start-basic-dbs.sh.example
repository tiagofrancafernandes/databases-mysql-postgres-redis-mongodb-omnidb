#!/bin/bash

CURRENT_DIR=$(dirname $(readlink -f "$0"))
UTILS_DIR="${CURRENT_DIR}/../utils"

source "${UTILS_DIR}/.common-VARS.sh"
source "${UTILS_DIR}/.common-functions.sh"

export DEV_DB_VERBOSE_MODE=$(normalize_bool_as_num 'DEV_DB_VERBOSE_MODE' 0)
export VERBOSE_MODE=$(normalize_bool_as_num 'VERBOSE_MODE' 0)

DEV_DB_VERBOSE_MODE="${DEV_DB_VERBOSE_MODE:-$VERBOSE_MODE}"

## Normalize value to 0 or 1
case "${DEV_DB_VERBOSE_MODE,,}" in
  1|on|true|yes)
    DEV_DB_VERBOSE_MODE=1
    ;;
  '')
    DEV_DB_VERBOSE_MODE=1
    ;;
  0|off|false|no)
    DEV_DB_VERBOSE_MODE=0
    ;;
  *)
    # echo "⚠️  Invalid value for DEV_DB_VERBOSE_MODE: '$DEV_DB_VERBOSE_MODE'"
    DEV_DB_VERBOSE_MODE=0
    ;;
esac

## Normalize value to 0 or 1
case "${VERBOSE_MODE,,}" in
  1|on|true|yes)
    VERBOSE_MODE=1
    ;;
  '')
    VERBOSE_MODE=$DEV_DB_VERBOSE_MODE
    ;;
  0|off|false|no)
    VERBOSE_MODE=0
    ;;
  *)
    # echo "⚠️  Invalid value for VERBOSE_MODE: '$VERBOSE_MODE'"
    VERBOSE_MODE=$DEV_DB_VERBOSE_MODE
    ;;
esac

echo "DEV_DB_VERBOSE_MODE $DEV_DB_VERBOSE_MODE"
echo "VERBOSE_MODE $VERBOSE_MODE"
echo "PROJECT_DIR $PROJECT_DIR"

if [[ $VERBOSE_MODE -ne 0 ]]; then
    set -x
fi

if [ ! -d ${PROJECT_DIR} ]; then
    ___verbose_message "Error!"
    ___verbose_message "env 'PROJECT_DIR' is not a valid directory"
    ___verbose_message ""
    exit 4
fi

WHICH_BIN=$(which docker-compose)
DOCKER_COMPOSE_BIN="${DOCKER_COMPOSE_BIN:-$WHICH_BIN}"
#DEFAULT_SERVICE="redis pg mysql mongodb mailhog php"
# DEFAULT_SERVICE="redis pg mysql mailpit minio1"
DEFAULT_SERVICE="redis pg mysql mailpit minio1 mariadb"
SERVICES_TO_START=${SERVICES_TO_START:-${DEFAULT_SERVICE}}

___verbose_message "
    Running file:
    '${CURRENT_DIR}/${CURRENT_FILE}' $@

    Params: $@
"

if [ -z $DOCKER_COMPOSE_BIN ]; then
    ___verbose_message "
    Error!
    env 'DOCKER_COMPOSE_BIN' is not set or docker-compose is not installed
    "
    exit 4
else
    if [ -f $DOCKER_COMPOSE_BIN ]; then
        if [ -d $PROJECT_DIR ]; then
            cd "${PROJECT_DIR}"

            if [ -f "${CURRENT_DIR}/../docker-compose.yml" ]; then
                ${DOCKER_COMPOSE_BIN} up -d ${SERVICES_TO_START} $@

                if [ $? -ne 0 ]; then
                    ___verbose_message "
                    [!] Erro ao iniciar o banco(s) de dados
                    "
                fi
            else
                ___verbose_message "
                Error!
                File '${CURRENT_DIR}/../docker-compose.yml' not found
                "
                exit 4
            fi
        else
            ___verbose_message "
            Error!
            env 'PROJECT_DIR' is not a valid directory
            "
            exit 4
        fi
    fi
fi
