#!/bin/bash

init_log() {
  touch "$1"
}

log() {
  echo "$(date '+%F %T') [$1] $2" | tee -a "$LOG"
}

load_config() {
  REGIONS=($(yq '.regions[]' "$1"))
}
