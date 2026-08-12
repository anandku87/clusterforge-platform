# ==========================================
# Stage 1: Build
# ==========================================
FROM golang:1.26-alpine AS builder

WORKDIR /app

# Install CA certificates and git for dependency resolution
RUN apk add --no-cache ca-certificates git

# Copy Go module files first
# This allows Docker to cache dependency downloads
# when application source code changes.
COPY go.mod go.sum ./

RUN go mod download

# Copy application source
COPY . .

# Build a statically linked Linux binary
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -o clusterforge-backend ./cmd/server


# ==========================================
# Stage 2: Runtime
# ==========================================
FROM alpine:3.22

WORKDIR /app

# Install CA certificates for HTTPS communication
RUN apk add --no-cache ca-certificates

# Copy only the compiled application
COPY --from=builder /app/clusterforge-backend .

# Copy application configuration
COPY --from=builder /app/configs ./configs

# Application HTTP port
EXPOSE 8080

# Start ClusterForge backend
ENTRYPOINT ["./clusterforge-backend"]
