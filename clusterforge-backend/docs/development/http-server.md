# ClusterForge Backend – HTTP Server

## Overview

The ClusterForge backend uses Go's standard `net/http` package to provide the HTTP server layer.

The HTTP server is responsible for:

- Starting the backend HTTP service
- Listening on the configured host and port
- Registering the application router
- Serving backend API endpoints
- Supporting graceful shutdown
- Handling termination signals safely

The HTTP server is intentionally implemented using Go's standard library to keep the initial backend foundation lightweight and easy to maintain.

---

# Architecture

The current HTTP server flow is:

```text
                    Application
                         │
                         ▼
                  cmd/server/main.go
                         │
                         │ loads configuration
                         │ initializes logging
                         ▼
                  server.New(cfg)
                         │
                         ▼
                   HTTP Server
                         │
                         ├── Host
                         ├── Port
                         └── Router
                              │
                              ▼
                         API Endpoints
```

The server configuration is loaded through the configuration package and passed into the server package.

---

# Implementation

The HTTP server implementation is located under:

```text
internal/server/
```

Current structure:

```text
internal/
└── server/
    └── server.go
```

The server package provides the following functionality:

- Server creation
- HTTP server configuration
- Router integration
- Server lifecycle management
- Graceful shutdown support

---

# Server Structure

The server is represented using a `Server` structure that contains the underlying Go HTTP server.

Conceptually:

```go
type Server struct {
    httpServer *http.Server
}
```

The underlying `http.Server` is responsible for managing the network listener and HTTP request handling.

---

# Server Creation

The server is created through:

```go
server.New(cfg)
```

The configuration object provides the host and port.

The server creates the HTTP address using:

```text
host:port
```

For example:

```text
localhost:8080
```

or, when running inside a container:

```text
0.0.0.0:8080
```

---

# Router Integration


## Router Integration

The HTTP server delegates route registration to the router, while API route registration is maintained in a dedicated package.

### Router Implementation

File: `internal/server/router.go`

The router creates an HTTP request multiplexer and registers both the existing backend endpoints and the versioned API endpoints.

```go
func NewRouter(cfg *config.Config) http.Handler {
    mux := http.NewServeMux()

    // Existing backend endpoints
    mux.HandleFunc("/health", HealthHandler)
    mux.Handle("/version", VersionHandler(cfg))

    // Versioned API routes
    routes.Register(mux)

    return mux
}
```

### API Route Registration

File: `internal/api/routes/routes.go`

The API routes are registered centrally:

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/api/v1/health` | Check API health |
| GET | `/api/v1/version` | Retrieve API version |
| POST | `/api/v1/clusters` | Submit a cluster creation request |
| GET | `/api/v1/clusters/{id}` | Retrieve a cluster by ID |

The `/api/v1/clusters/` route uses the cluster ID in the URL path. A request without an ID returns `400 Bad Request`.

### API Handler Responsibilities

Files:
- `internal/api/handlers/health.go`
- `internal/api/handlers/version.go`
- `internal/api/handlers/clusters.go`

Handlers process HTTP requests, call validation where required, and use the shared response package to format API responses.

The Create Cluster handler currently accepts a validated request and returns `202 Accepted` with a `PENDING` status. It does not yet execute infrastructure provisioning or persist cluster records.

### Request Validation

File: `internal/api/validation/cluster.go`

The Create Cluster API validates the following required fields:

- `name`
- `environment`
- `region`

Empty and whitespace-only values are rejected with `400 Bad Request` and the `VALIDATION_ERROR` code. Malformed JSON is rejected with `400 Bad Request` and the `INVALID_REQUEST` code.

### Standard API Responses

File: `internal/api/response/response.go`

Successful API responses use the following structure:

```json
{
  "success": true,
  "data": {
    "status": "UP"
  }
}
```

Error responses use the following structure:

```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Cluster name is required"
  }
}
```

The response package centralizes JSON response formatting so API handlers follow a consistent contract.


---

# Configuration

The server uses the application configuration defined in:

```text
configs/config.yaml
```

Example development configuration:

```yaml
server:
  host: localhost
  port: 8080
```

When running inside Docker, the server must listen on all container interfaces:

```yaml
server:
  host: 0.0.0.0
  port: 8080
```

## Why `0.0.0.0` is required in Docker

Inside a container:

```text
localhost
```

refers to the container itself.

When Docker publishes the port:

```bash
docker run --rm -p 8080:8080 clusterforge-backend:0.1.0
```

the application must listen on:

```text
0.0.0.0:8080
```

to accept traffic forwarded from outside the container.

---

# Starting the Server

The application entry point is:

```text
cmd/server/main.go
```

The startup flow is:

```text
Application Start
       │
       ▼
Load Configuration
       │
       ▼
Initialize Logger
       │
       ▼
Create HTTP Server
       │
       ▼
Start Listening
       │
       ▼
Serve HTTP Requests
```

The server startup is logged using structured logging.

Example:

```text
HTTP Server Starting
```

along with the configured host and port.

---

# HTTP Endpoints

The current backend provides basic endpoints for validating the HTTP server.

## Health Endpoint

```text
GET /health
```

Purpose:

- Verify that the HTTP server is running.
- Provide a simple health check for future infrastructure integration.

Test:

```bash
curl http://localhost:8080/health
```

Expected response:

```json
{
  "status": "UP"
}
```

---

## Version Endpoint

```text
GET /version
```

Purpose:

- Return application information.
- Verify that the backend API is responding correctly.
- Provide a basic mechanism to identify the running application version.

Test:

```bash
curl http://localhost:8080/version
```

Example response:

```json
{
  "name": "ClusterForge Backend",
  "version": "0.1.0",
  "environment": "development"
}
```

---

# Graceful Shutdown

The HTTP server supports graceful shutdown.

The application listens for termination signals and shuts down the HTTP server cleanly rather than terminating immediately.

The shutdown flow is:

```text
Termination Signal
       │
       ▼
Signal Handler
       │
       ▼
Shutdown Requested
       │
       ▼
HTTP Server Shutdown
       │
       ▼
Existing Requests Allowed to Complete
       │
       ▼
Server Stops
       │
       ▼
Application Exits
```

The implementation uses Go's:

```go
http.Server.Shutdown()
```

with a shutdown timeout.

---

# Expected Shutdown Behavior

When the application receives a termination signal, a message similar to the following is logged:

```text
Shutdown signal received
```

The server then performs a graceful shutdown.

The expected Go error:

```text
http: Server closed
```

is not treated as an application failure when it occurs as part of the intentional shutdown process.

This distinction is important because `http.ErrServerClosed` is an expected result when the HTTP server is intentionally stopped.

---

# Local Development

Start the backend using:

```bash
go run cmd/server/main.go
```

Expected startup logs include:

```text
ClusterForge Backend Starting
Application Information
Server Configuration
HTTP Server Starting
```

The backend should then be available at:

```text
http://localhost:8080
```

---

# Local Verification

## Verify Health

```bash
curl http://localhost:8080/health
```

Expected:

```json
{
  "status": "UP"
}
```

## Verify Version

```bash
curl http://localhost:8080/version
```

Expected response should contain:

```text
ClusterForge Backend
0.1.0
development
```

---

# Docker Verification

Build the backend:

```bash
docker build -t clusterforge-backend:0.1.0 .
```

Run:

```bash
docker run --rm -p 8080:8080 clusterforge-backend:0.1.0
```

Verify:

```bash
curl http://localhost:8080/health
```

and:

```bash
curl http://localhost:8080/version
```

The same HTTP endpoints should work when the backend runs inside the Docker container.

---

# Server Lifecycle

The complete lifecycle is:

```text
                Start
                  │
                  ▼
          Load Configuration
                  │
                  ▼
           Initialize Logger
                  │
                  ▼
           Create HTTP Server
                  │
                  ▼
             Start Server
                  │
                  ▼
           Serve HTTP Requests
                  │
                  │
          ┌───────┴────────┐
          │                │
          ▼                ▼
       /health          /version
          │                │
          └───────┬────────┘
                  │
                  ▼
         Termination Signal
                  │
                  ▼
        Graceful Shutdown
                  │
                  ▼
              Exit
```

---

# Design Principles

The HTTP server implementation follows these principles:

### Separation of Concerns

The HTTP server manages server lifecycle and networking.

The router manages endpoint routing.

Individual handlers manage API behavior.

Configuration is handled by the configuration package.

Logging is handled through the centralized logging implementation.

### Configuration Driven

Host and port are not hard-coded into the HTTP server.

They are loaded from application configuration.

### Graceful Lifecycle Management

The server should start cleanly and shut down gracefully when the application receives a termination signal.

### Container Compatibility

The server must be capable of listening on:

```text
0.0.0.0
```

when running inside a container.

---

# Current Status

The HTTP server foundation is complete.

Implemented:

- [x] Go HTTP server
- [x] Configurable host
- [x] Configurable port
- [x] Router integration
- [x] Health endpoint
- [x] Version endpoint
- [x] Structured startup logging
- [x] Graceful shutdown
- [x] Shutdown timeout
- [x] Container networking support
- [x] Docker runtime verification

---

# Future Enhancements

The following capabilities are intentionally deferred to future development stories:

- REST API expansion
- Request validation
- Middleware
- Authentication
- Authorization
- Request logging middleware
- Request ID / correlation ID
- Error handling middleware
- API versioning
- Metrics
- Tracing
- Rate limiting
- OpenAPI specification
- Production HTTP server hardening

These capabilities will be introduced as the backend evolves beyond the initial foundation.

---

# Related Documentation

Related backend documentation:

```text
docs/development/
├── configuration-package.md
├── http-server.md
└── docker.md
```

The HTTP server depends on the configuration and logging foundations implemented earlier in the backend development lifecycle.