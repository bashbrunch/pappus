prepare

expect "GET" "/" "" "" "hello, pappus!"
expect "GET" "/health" "" "" "healthy"
expect "GET" "/healthy" "" "" "not found"
expect "GET" "/test" "" "" "test"
expect "POST" "/test" "" "" "POST"
expect "DELETE" "/test" "" "" "DELETE"
expect "GET" "/test/123" "" "" "123"
expect "PUT" "/test/123" "" "" "PUT\n123"
expect "PATCH" "/test/123" "" "" "PATCH\n123"

