#!/usr/bin/env bash

get_var_value() {
    local var_name="$1"

    if [ -n "${ZSH_VERSION:-}" ]; then
        # Zsh
        print -r -- "${(P)var_name:-}"
    else
        # Bash
        printf '%s' "${!var_name:-}"
    fi
}


##-------------------------------------------------------------------##
## normalize_bool_as_num <VAR_NAME> [DEFAULT]
## Converts environment variable to numeric boolean (1 or 0).
## - VAR_NAME: name of the variable to normalize (not its value)
## - DEFAULT:  default value if invalid or undefined (0 or 1)
##-------------------------------------------------------------------##
normalize_bool_as_num() {
    local var_name="$1"
    local default="${2:-0}"

    local value=$(get_var_value $var_name)

    if is_truthy "$value"; then
        echo 1
    elif is_falsy "$value"; then
        echo 0
    else
        echo $default
    fi
}

is_truthy() {
    ## if is_truthy "$MY_VAR"; then
    ##     echo "🔊 Verdadeiro"
    ## else
    ##     echo "🔇 Falso"
    ## fi

    local value
    value=$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')
    [[ "$value" =~ ^(1|on|true|yes)$ ]]
}

is_falsy() {
    ## if is_falsy "$MY_VAR"; then
    ##     echo "🔇 Falso"
    ## else
    ##     echo "🔊 Verdadeiro"
    ## fi

    local value
    value=$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')

    if [[ "$value" =~ ^(0|off|false|no)?$ ]]; then
        return 0  # true → é falsy
    else
        return 1  # false → não é falsy
    fi
}


___verbose_message() {
    local _VERBOSE_MODE=${VERBOSE_MODE:-0}

    local value=$(printf '%s' "$LOAD_ALIAS_VERBOSE_MODE" | tr '[:upper:]' '[:lower:]')
    if [[ "$value" =~ ^(1|on|true|yes)$ ]]; then
        _VERBOSE_MODE=1
    else
        _VERBOSE_MODE=0
    fi

    if [ ${_VERBOSE_MODE} -eq 1 ]; then
        echo -e "${@}";
    fi
}
