PAPPUS_ROOT="."
TESTS_ROOT="$PAPPUS_ROOT/tests"

source "$TESTS_ROOT/core/analytics.sh"
source "$TESTS_ROOT/core/setup.sh"

suites=$(ls "$TESTS_ROOT/suites")
port=52109

run_suite_tests() {
  local port="$1"
  local name="$2"

  export PAPPUS_ROOT="$PAPPUS_ROOT"
  export PORT="$port"
  export TEST_DIR="${TESTS_ROOT}/suites/${name}"

  bash "${TEST_DIR}/main.sh"
}

for suite in $suites; do
  run_suite_tests "$port" "$suite" &
  port=$((port + 1))
done

wait

