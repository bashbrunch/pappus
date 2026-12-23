#!/bin/bash

pappus_root="."

if [ -n "$PAPPUS_ROOT" ]; then
  pappus_root="$PAPPUS_ROOT"
fi

source "$pappus_root/src/init.sh"

