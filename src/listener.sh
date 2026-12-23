pappus_listen() {
  local port="$1"
  local worker_id

  printf "Serving now...\n"
  printf "Port: %s\n\n" "$port"

  while true; do
    worker_id=$(pappus_worker_start "$worker_id")
    pappus_worker_listen "$port" "$worker_id"
  done
}

