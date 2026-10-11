
## Cluster API Architecture

### Overview

The ClusterForge backend exposes a versioned REST API that provides the initial interface for cluster management requests.

The API foundation establishes a separation between HTTP server lifecycle, route registration, request handling, request validation, API models, and response formatting.

The current implementation supports health and version checks, cluster creation requests, and cluster retrieval by ID.

### Package Structure

```text
internal/
├── api/
│   ├── handlers/
│   │   ├── health.go
│   │   ├── version.go
│   │   └── clusters.go
│   ├── response/
│   │   └── response.go
│   ├── routes/
│   │   └── routes.go
│   └── validation/
│       └── cluster.go
├── models/
│   └── cluster.go
└── server/
    ├── handlers.go
    ├── router.go
    └── server.go
```

### Component Responsibilities

| Component | Responsibility |
|---|---|
| `internal/server` | HTTP server lifecycle, server configuration, and integration with the router |
| `internal/api/routes` | Central registration of versioned API endpoints |
| `internal/api/handlers` | Processing HTTP requests and invoking validation and response helpers |
| `internal/api/validation` | Validating required cluster creation fields |
| `internal/models` | Defining cluster request and response structures |
| `internal/api/response` | Providing a consistent JSON success and error response format |

### API Endpoints

| Method | Endpoint | Expected behavior |
|---|---|---|
| GET | `/api/v1/health` | Returns API health status |
| GET | `/api/v1/version` | Returns the API version |
| POST | `/api/v1/clusters` | Validates and accepts a cluster creation request |
| GET | `/api/v1/clusters/{id}` | Returns the current placeholder cluster response for the supplied ID |

The existing `/health` and `/version` endpoints remain available for compatibility with the original backend implementation.

### Cluster Creation Request

The Create Cluster API accepts a JSON request containing these fields:

```json
{
  "name": "test-cluster",
  "environment": "dev",
  "region": "asia-south1"
}
```

All three fields are required. Empty or whitespace-only values are rejected.

### Validation and Error Handling

Cluster creation requests are validated before the API accepts them.

| Condition | HTTP status | Error code |
|---|---|---|
| Malformed JSON | 400 Bad Request | `INVALID_REQUEST` |
| Missing or whitespace-only cluster name | 400 Bad Request | `VALIDATION_ERROR` |
| Missing or whitespace-only environment | 400 Bad Request | `VALIDATION_ERROR` |
| Missing or whitespace-only region | 400 Bad Request | `VALIDATION_ERROR` |
| Missing cluster ID in the retrieval path | 400 Bad Request | `INVALID_CLUSTER_ID` |

API errors use the shared response format:

```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Cluster name is required"
  }
}
```

### Current Implementation Limitations

The Cluster API establishes the initial request and response contract. It is not yet connected to persistent cluster storage or infrastructure provisioning.

- Cluster creation returns HTTP `202 Accepted` with a placeholder ID of `pending` and status `PENDING`.
- Cluster retrieval returns a placeholder response rather than querying a persistent cluster record.
- The API models currently contain the initial fields required for the cluster request workflow.
- Infrastructure provisioning, asynchronous job processing, and persistent cluster lifecycle management remain separate future implementation tasks.

### Architectural Principles

- **Separation of concerns:** Server lifecycle, routes, handlers, validation, models, and response formatting have distinct responsibilities.
- **Consistent API contract:** Endpoints use a common success and error response structure.
- **Versioned endpoints:** Public API routes use the `/api/v1` prefix.
- **Validation before acceptance:** Required cluster configuration fields are checked before a creation request is accepted.
- **Provisioning independence:** API request handling is separated from the future infrastructure provisioning implementation.
