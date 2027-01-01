VERSION=0.2.11

check:
	go test -v .
	go test -race

lint:
	golangci-lint run ./...

bench:
	go test -bench '^BenchmarkEach' -benchmem -run=^$ ./...
	go test -bench '^BenchmarkByteToFloat' -benchmem -run=^$ ./...
