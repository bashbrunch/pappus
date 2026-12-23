pappus_worker_start() {
  local worker_id=$(printf '%08d' "$RANDOM")
  mkdir -p "/tmp/pappus_w${worker_id}"
  printf "%s" "$worker_id"
}

pappus_worker_handle() {
  local worker_id="$1"
  local fifo="$2"
  local output="$3"
  local request=""

  while IFS= read -r line; do
    request+="$line"$'\n'
    [[ "$line" == $'\r' ]] && break
  done

  pappus_handle_request \
    "$request" \
    "$fifo" \
    > "$output"
}

pappus_worker_listen() {
  local port="$1"
  local worker_id="$2"
  local worker_dir="/tmp/pappus_w${worker_id}"

  local fifo="${worker_dir}/.fifo"
  local output="${worker_dir}/.output"

  local out_pid

  mkfifo "$fifo"
  mkfifo "$output"

  cat < "$output" &
  out_pid=$!

  nc -l "$port" < "$fifo" \
    | pappus_worker_handle \
      "$worker_id" \
      "$fifo" \
      "$output" > "$fifo"

  wait "$out_pid" 2>/dev/null
  kill "$out_pid" 2>/dev/null

  rm -rf "$worker_dir"
}

