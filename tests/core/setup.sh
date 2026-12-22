export test_tmp_dir=$(mktemp -d)

printf "" >> "${test_tmp_dir}/failed"
printf "" >> "${test_tmp_dir}/passed"

expect() {
  sleep 5

  local method=$1
  local endpoint=$2
  local expected=$3
  local content=""
  local extra_headers=""

  if [[ ! -z "$4" ]]; then
    content="$4"
  fi

  if [[ ! -z "$5" ]]; then
    extra_headers="$5"
  fi

  local response=$(curl -s "${URL}${endpoint}" \
    -X "${method}" \
    -d "${content}" \
    -H "${extra_headers}" \
    -w "\n---%{http_code}--%{time_total}"
  )

  local result="${response%---*}"
  local stats="${response##*---}"
  local status="${stats%--*}"
  local latency="${stats#*--}"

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
  local healthy=""

  for i in $(seq 1 10); do
    healthy=$(curl -s "${URL}/health")

    if [[ $healthy == "healthy" ]]; then
      break
    fi

    sleep 1
  done

  if [[ $healthy != "healthy" ]]; then
    printf "Server failed to start\n"
    exit 1
  fi
}

export -f expect
export -f check
export -f prepare

