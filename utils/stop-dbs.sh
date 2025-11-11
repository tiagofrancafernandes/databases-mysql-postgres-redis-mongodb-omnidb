#!/bin/bash

CURRENT_DIR=$(dirname $(readlink -f "$0"))
BASE_DIR=$(realpath "${CURRENT_DIR}/../")

UTILS_DIR="${CURRENT_DIR}/../utils"
source "${UTILS_DIR}/.common-VARS.sh"
source "${UTILS_DIR}/.common-functions.sh"

DOCKER_PROJECT_BASE_DIR=${DOCKER_PROJECT_BASE_DIR:-"${BASE_DIR}"}

if [ ! -d ${DOCKER_PROJECT_BASE_DIR} ]; then
    echo -e "Error!"
    echo -e "env 'DOCKER_PROJECT_BASE_DIR' is not a valid directory"
    echo -e ""
    exit 4
fi

DOCKER_COMPOSE_BIN=${DOCKER_COMPOSE_BIN:-/usr/local/bin/docker-compose}
SERVICES_TO_STOP=${SERVICES_TO_STOP:-${DEFAULT_SERVICE}}

SERVICES_TO_STOP=${SERVICES_TO_STOP}

echo -e "Runing file:"
echo -e "'${CURRENT_DIR}/$0' $@"
echo -e ""
echo -e "Params: $@"
echo -e ""

if [ -d $DOCKER_PROJECT_BASE_DIR ]; then
    cd "${DOCKER_PROJECT_BASE_DIR}"

    if [ -f "docker-compose.yml" ]; then
        ${DOCKER_COMPOSE_BIN} stop ${SERVICES_TO_STOP} $@
    fi
fi
