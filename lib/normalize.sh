IN="$BASE_DIR/output/data/raw/$AWS_REGION"
OUT="$BASE_DIR/output/data/normalized"
mkdir -p "$OUT"

jq '.Vpcs[] | {
  id: .VpcId,
  cidr: .CidrBlock,
  name: (.Tags[]? | select(.Key=="Name").Value // "unnamed")
}' "$IN/vpcs.json" > "$OUT/vpcs.json"

jq '.Subnets[] | {
  id: .SubnetId,
  vpc: .VpcId,
  cidr: .CidrBlock,
  az: .AvailabilityZone
}' "$IN/subnets.json" > "$OUT/subnets.json"
