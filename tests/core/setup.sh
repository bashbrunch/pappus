export test_tmp_dir=$(mktemp -d)

printf "" >> "${test_tmp_dir}/failed"
printf "" >> "${test_tmp_dir}/passed"

expect() {
  local method=$1
  local endpoint=$2
  local password=$3
  local content=$4
  local expected=$5

  local response=$(curl -s "${URL}${endpoint}" \
    -X "${method}" \
    -H "Authorization: ${password}" \
    -d "${content}" \
    -w "\n%{http_code}\n%{time_total}"
  )

  local result=$(echo "${response}" | tail -r | tail -n +3 | tail -r)
  local status=$(echo "${response}" | tail -n 2 | head -n 1)
  local latency=$(echo "${response}" | tail -n 1)

  if grep -qzE "${expected}" <<< "${result}"; then
    printf "passed ${status} ${latency}\n" >> "${test_tmp_dir}/passed"
    return 0
  fi

  printf "Test failed:\n"
  printf "  Endpoint: [${method}] ${endpoint}\n"
  printf "  Password: '${password}'\n"
  printf "  Content: '${content}'\n"
  printf "  Expected: '${expected}'\n"
  printf "  Received: '${result}'\n"

  printf "failed\n" >> "${test_tmp_dir}/failed"
}

check() {
  local endpoint=$1
  local index=$2

  if [[ -z "$index" ]]; then
    index=1
  fi

  result=$(curl -s "${URL}/${endpoint}")
  printf "$result" | head -n $((index)) | tail -n 1
}

prepare() {
  source "$PAPPUS_ROOT/pappus.sh"
  source "$TEST_DIR/api.sh"

  pappus_listen $PORT > /dev/null 2>&1 &
  pid=$!

  cleanup() {
    kill "$pid" 2>/dev/null
    wait "$pid" 2>/dev/null
  }

  trap cleanup EXIT

  URL="http://localhost:$PORT"

  sleep 2
}

export -f expect
export -f check
export -f prepare

