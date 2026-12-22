pappus_routes=()

pappus_route() {
  local method="$1"
  local path="$2"
  local handler="$3"

  pappus_routes+=("$path $method $handler")
}

