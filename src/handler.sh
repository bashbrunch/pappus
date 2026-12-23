pappus_handle_request() {
  local request="$1"  
  local fifo="$2"

  fifo_print() {
    printf "$@" >> "$fifo"
  }

  local info="${request%%$'\r\n'*}"
  local method="${info%% *}"
  local path="${info#* }"
  
  path="${path%% *}"

  local resp_data="404"$'\n'"not found"
  local route_path
  local route_method
  local route_handler

  for route in "${pappus_routes[@]}"; do
    route_path="${route%% *}"
    route_method="${route#* }"
    route_method="${route_method%% *}"
    route_handler="${route##* }"

    if [[ ! "$route_method" =~ "$method" ]]; then
      continue
    fi

    if [[ ! "$path" =~ $route_path ]]; then
      continue
    fi

    command_exists=$(command -v \
      "$route_handler" 2>/dev/null
    )

    if [[ ! $command_exists ]]; then
      resp_data="500"$'\n'"server error"
      break
    fi

    resp_data="$($route_handler \
      "${method}" \
      "${path}" \
      "${request}" \
    )"

    status=$?

    if [[ $status -ne 0 ]]; then
      resp_data="500"$'\n'"server error"
    fi

    break
  done

  local resp_status="${resp_data%%$'\n'*}"
  local resp_body="${resp_data#*$'\n'}"

  printf "%s [%s] (%s) %s\n" \
    $(date -u +%FT%T.%NZ) \
    "$method" \
    "$resp_status" \
    "$path"

  fifo_print "HTTP/1.1 ${resp_status}\r\n"
  fifo_print "Content-Type: text/plain\r\n"
  fifo_print "Content-Length: ${#resp_body}\r\n"
  fifo_print "Connection: close\r\n"
  fifo_print "\r\n"
  fifo_print "%b" "$resp_body"
}

