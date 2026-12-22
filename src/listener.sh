pappus_listen() {
  local port="$1"

  printf "Serving now...\n"
  printf "Port: %s\n\n" "$port"

  while true; do
    output=$(mktemp -u)
    fifo=$(mktemp -u)

    mkfifo "$fifo"
    mkfifo "$output"

    cat < "$output" &
    pid=$!

    nc -l "$port" < "$fifo" | {
      request=""

      while IFS= read -r line; do
        request+="$line"$'\n'
        [[ "$line" == $'\r' ]] && break
      done

      pappus_handle_request \
        "$request" \
        "$fifo" \
        > "$output"
    } > "$fifo"

    wait "$pid" 2>/dev/null
    kill "$pid" 2>/dev/null

    rm -f "$output"
    rm -f "$fifo"
  done
}

