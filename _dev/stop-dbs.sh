#!/bin/bash

CURRENT_DIR=$(dirname $(readlink -f "$0"))
CURRENT_FILE=$(basename "$0")
BASE_DIR=$(realpath "${CURRENT_DIR}/../")

UTILS_DIR="${CURRENT_DIR}/../utils"

source "${UTILS_DIR}/.common-VARS.sh"
source "${UTILS_DIR}/.common-functions.sh"

DOCKER_PROJECT_BASE_DIR=${DOCKER_PROJECT_BASE_DIR:-"${BASE_DIR}"}

VERBOSE_MODE=${VERBOSE_MODE:-0}

___verbose_message() {
    if [ ${VERBOSE_MODE} -eq 1 ]; then
        echo -e "${@}";
    fi
}

if [ ! -d ${PROJECT_DIR} ]; then
    ___verbose_message "
    Error!
    env 'PROJECT_DIR' is not a valid directory
    "
    exit 4
fi

DOCKER_COMPOSE_BIN=${DOCKER_COMPOSE_BIN:-/usr/local/bin/docker-compose}

SERVICES_TO_STOP=${SERVICES_TO_STOP}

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
                ${DOCKER_COMPOSE_BIN} stop ${SERVICES_TO_START} $@

                if [ $? -ne 0 ]; then
                    ___verbose_message "
                    [!] Erro ao parar o banco(s) de dados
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
