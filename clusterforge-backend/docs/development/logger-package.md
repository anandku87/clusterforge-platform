# Logger Package

## Overview

The Logger Package provides centralized, structured logging for the ClusterForge backend.

Instead of using `fmt.Println()` or Go's standard `log` package, the backend uses Uber's **Zap** logger to produce consistent, structured, and configurable logs.

The logger is initialized during application startup and is available throughout the application via a shared logger instance.

---

# Objectives

The logging package is designed to:

- Provide centralized logging
- Produce structured logs
- Support configurable log levels
- Improve observability
- Simplify debugging
- Enable future integration with cloud logging platforms

---

# Current Features

The package currently supports:

- Structured logging using Uber Zap
- Development and Production logging modes
- Centralized logger initialization
- Log level configuration through the Configuration Package
- Shared logger instance

---

# Directory Structure

```
clusterforge-backend/

internal/
    config/
        logger.go
```

---

# Logger Initialization

The logger is initialized during application startup.

Example:

```go
cfg, err := config.Load()
if err != nil {
    panic(err)
}

err = config.InitLogger(cfg.Logging)
if err != nil {
    panic(err)
}
```

---

# Logger Configuration

Current configuration

```yaml
logging:
  level: info
```

Supported values

| Level | Description |
|--------|-------------|
| debug | Human-readable development logging |
| info | JSON production logging |

---

# Usage

Example

```go
config.Logger.Info(
    "Server Configuration",
    zap.String("host", cfg.Server.Host),
    zap.Int("port", cfg.Server.Port),
)
```

---

# Example Output

Production

```json
{
  "level":"info",
  "msg":"Server Configuration",
  "host":"localhost",
  "port":8080
}
```

Development

```
INFO    Server Configuration
        host=localhost
        port=8080
```

---

# Structured Logging

Instead of

```go
fmt.Println("Server started")
```

the application uses

```go
config.Logger.Info(
    "Server Started",
    zap.String("host", host),
    zap.Int("port", port),
)
```

Structured logs are easier to:

- Search
- Filter
- Aggregate
- Analyze

---

# Current Limitations

The current implementation does not yet support:

- Log files
- Log rotation
- Correlation IDs
- Request IDs
- Trace IDs
- OpenTelemetry integration
- Cloud Logging integration
- Log sampling

These capabilities will be implemented in future stories.

---

# Future Roadmap

## Phase 1

- Configurable log levels
- Logger wrapper

## Phase 2

- File logging
- Log rotation

## Phase 3

- Request tracing
- Correlation IDs

## Phase 4

- OpenTelemetry
- Google Cloud Logging
- Azure Monitor
- AWS CloudWatch
- OCI Logging

---

# Best Practices

- Never use fmt.Println() for application logs.
- Never use the standard log package.
- Always use structured logging.
- Log meaningful events.
- Avoid logging sensitive information.
- Keep log messages concise and descriptive.

---

# References

- Uber Zap

https://github.com/uber-go/zap

---

# Document History

| Version | Date | Author | Description |
|----------|------|--------|-------------|
| 1.0 | 2026 | Anand Kulkarni | Initial logging package implementation |