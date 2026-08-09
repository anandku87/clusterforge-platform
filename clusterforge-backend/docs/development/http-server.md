# ClusterForge HTTP Server

## Overview

The ClusterForge HTTP Server provides the HTTP infrastructure for the backend application.

It is responsible for:

- Creating the HTTP server
- Configuring the server address
- Registering HTTP routes
- Starting the server
- Serving REST API requests

The server is implemented using Go's standard `net/http` package.

---

## Directory Structure

```text
internal/server/
├── server.go
├── router.go
└── handlers.go