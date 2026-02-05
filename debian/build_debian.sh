#!/bin/bash

if [[ $EUID -ne 0 ]]; then
   echo "Este script no se está ejecutando como root. Relanzando con sudo..."
   exec sudo "$0" "$@"
fi

./debian_first_stage.sh && ./debian_second_stage.sh && ./debian_emsi_stage.sh

