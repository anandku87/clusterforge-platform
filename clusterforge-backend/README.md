# ClusterForge Backend

## Overview

ClusterForge Backend is a Go-based backend service that provides the API and orchestration layer for infrastructure provisioning.

The backend is responsible for:

- Receiving API requests
- Managing application configuration
- Structured logging
- HTTP server
- Health monitoring
- Version information
- Infrastructure orchestration (future)
- Integration with Infrastructure as Code (future)

---

# Technology Stack

| Technology | Purpose |
|------------|---------|
| Go | Backend language |
| net/http | HTTP server |
| Zap | Structured logging |
| Viper | Configuration management |
| Docker | Containerization |
| OpenTofu | Infrastructure provisioning (future integration) |

---

# Current Architecture

```
                User
                  │
                  ▼
        Frontend Application
                  │
            REST API Calls
                  │
                  ▼
       ClusterForge Backend (Go)
                  │
        Business Logic / APIs
                  │
                  ▼
      Infrastructure Provisioning
           (Future Integration)
```

---

# Repository Structure

```
clusterforge-backend
├── cmd/
│   └── server/
├── configs/
├── docs/
├── internal/
│   ├── api/
│   ├── cluster/
│   ├── config/
│   ├── database/
│   ├── jobs/
│   ├── middleware/
│   ├── models/
│   ├── provisioner/
│   └── server/
├── Dockerfile
├── go.mod
├── go.sum
└── README.md
```

---

# Features Implemented

## Backend Foundation

- Go module
- Backend project structure
- Configuration package
- Structured logging
- HTTP server
- Router
- Health endpoint
- Version endpoint
- Graceful shutdown
- Docker containerization

---

# Local Development

## Install dependencies

```bash
go mod tidy
```

## Format code

```bash
go fmt ./...
```

## Build

```bash
go build ./...
```

## Run

```bash
go run cmd/server/main.go
```

---

# Health Endpoint

```
GET /health
```

Example:

```bash
curl http://localhost:8080/health
```

Response

```json
{
  "status":"UP"
}
```

---

# Version Endpoint

```
GET /version
```

Example

```bash
curl http://localhost:8080/version
```

---

# Docker

## Build

```bash
docker build -t clusterforge-backend:0.1.0 .
```

## Run

```bash
docker run --rm -p 8080:8080 clusterforge-backend:0.1.0
```

---

# Documentation

Detailed documentation is available under:

```
docs/development/
```

Current documents include:

- HTTP Server
- Docker

---

# Development Roadmap

Completed

- Backend foundation
- Configuration
- Logging
- HTTP Server
- REST API foundation
- Graceful shutdown
- Docker

Upcoming

- REST APIs
- Authentication
- Database integration
- Provisioning engine
- OpenTofu integration
- Background jobs
- CI/CD
- Testing
- Observability

---

# Contributing

1. Create a feature branch.
2. Implement the change.
3. Verify locally.
4. Update documentation.
5. Submit for review.

---

# License

This project is currently maintained as a personal engineering project.