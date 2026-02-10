IN="$BASE_DIR/output/data/raw/$AWS_REGION/routes.json"
SUBNETS="$BASE_DIR/output/data/normalized/subnets.json"
OUT="$BASE_DIR/output/data/relations"

mkdir -p "$OUT"

jq -s '
  .[0] as $subs |
  .[1].RouteTables[] as $rt |
  $subs | map(
    . + {
      type: (
        if ($rt.Routes[]?.GatewayId // "" | contains("igw"))
        then "public"
        else "private"
        end
      )
    }
  )
' "$SUBNETS" "$IN" > "$OUT/subnet-types.json"
