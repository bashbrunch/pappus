pappus_route "GET" "/$" "home"
home() {
  printf "200\n"
  printf "hello, pappus!\n"
}

pappus_route "GET" "/health$" "health"
health() {
  printf "200\n"
  printf "healthy\n"
}

pappus_route "GET" "/test$" "test_index"
test_index() {
  printf "200\n"
  printf "test\n"
}

pappus_route "GET" "/test/([a-zA-Z0-9_]+)$" "test_paths"
test_paths() {
  local path=$2
  local dynamic="${path#*/test/}"

  printf "200\n"
  printf "$dynamic\n"
}

pappus_route "(POST)|(DELETE)" "/test" "test_methods"
test_methods() {
  local method=$1
  local path=$2
  local request=$3
  
  printf "200\n"
  printf "$method\n"
}

pappus_route "(PUT)|(PATCH)" "/test/([0-9]+)$" "test_mix"
test_mix() {
  local method=$1
  local path=$2
  local dynamic="${path#*/test/}"

  printf "200\n"
  printf "$method\n"
  printf "$dynamic\n"
}

