prepare

expect "GET" "/" "" "" "hello, pappus!"
expect "GET" "/health" "" "" "healthy"
expect "GET" "/healthy" "" "" "not found"

