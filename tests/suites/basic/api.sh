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

