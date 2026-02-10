OUT="$BASE_DIR/output/diagrams/global-$AWS_REGION.mmd"
mkdir -p "$(dirname "$OUT")"

cat <<EOF > "$OUT"
graph TB
classDef vpc fill:#ECECEC,stroke:#333,stroke-width:2px
classDef public fill:#D6EAF8,stroke:#2E86C1
classDef private fill:#D5F5E3,stroke:#1E8449
EOF

jq -r '.[] | "  \(.id)[VPC\n\(.cidr)]:::vpc"' \
  "$BASE_DIR/output/data/normalized/vpcs.json" >> "$OUT"

jq -r '
  .[] |
  "  \(.vpc) --> \(.id)[Subnet\n\(.cidr)\n\(.type)]:::" +
  (if .type=="public" then "public" else "private" end)
' "$BASE_DIR/output/data/relations/subnet-types.json" >> "$OUT"
