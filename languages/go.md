## Go

- For single-executable applications, place `main.go` at the repository root. Use `cmd/` where multiple executables or the established project structure warrant it.
- Place application-specific packages under `internal/`.
- Expose public packages only where they are intentionally designed for external consumption.
- Use Go modules for dependency management.
- Format code using `gofmt`.
- Doc comments on exported identifiers must start with the identifier name.
- Place test files alongside the corresponding implementation files.
- Prefer table-driven tests where appropriate.
- Use small interfaces at the point of consumption where they improve testability or decoupling.
- `make test` must run `go test -race ./...` on supported platforms.
- Include `go vet` and applicable static analysis in the project's verification checks.
