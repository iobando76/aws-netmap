#!/bin/bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
LOG="$BASE_DIR/logs/aws-netmap.log"

mkdir -p "$BASE_DIR/logs"

source "$BASE_DIR/lib/utils.sh"

load_config "$BASE_DIR/config/config.yaml"
init_log "$LOG"

log "INFO" "aws-netmap started"

for REGION in "${REGIONS[@]}"; do
  export AWS_REGION="$REGION"
  log "INFO" "Processing region $REGION"

  "$BASE_DIR/lib/discover.sh"
  "$BASE_DIR/lib/normalize.sh"
  "$BASE_DIR/lib/classify.sh"
  "$BASE_DIR/lib/render-mermaid.sh"
  "$BASE_DIR/lib/render-docs.sh"
done

log "INFO" "aws-netmap completed"
