.PHONY: check

check:
	go mod download
	go mod verify
	go test -race ./...
	go test -bench=. -benchmem ./...
	@report=$$(mktemp) && trap 'rm -f "$$report"' EXIT && go test -coverprofile="$$report" ./... && go tool cover -func="$$report"
	golangci-lint run
	govulncheck ./...
