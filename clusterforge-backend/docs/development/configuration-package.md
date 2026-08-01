# Configuration Package

## Overview

The Configuration Package provides a centralized mechanism for loading and managing application configuration in the ClusterForge backend.

Instead of hardcoding values throughout the application, all runtime configuration is loaded from a YAML configuration file and mapped into strongly typed Go structures.

This package serves as the single source of truth for configuration across all backend components.

---

# Objectives

The configuration package is designed to:

- Centralize application configuration
- Eliminate hardcoded values
- Provide strongly typed configuration access
- Support multiple deployment environments
- Simplify future cloud-native deployments
- Improve maintainability and testability

---

# Current Features

The package currently supports:

- YAML configuration files
- Type-safe configuration structures
- Automatic unmarshalling using Viper
- Configuration loading during application startup
- Error handling for missing or invalid configuration files

---

# Directory Structure

```
clusterforge-backend/

configs/
    config.yaml

internal/
    config/
        config.go
```

---

# Configuration File

Location

```
configs/config.yaml
```

Current configuration

```yaml
application:
  name: ClusterForge Backend
  version: "0.1.0"
  environment: development

server:
  host: localhost
  port: 8080

logging:
  level: info
```

---

# Configuration Model

The configuration is represented using strongly typed Go structures.

```go
type Config struct {
    Application ApplicationConfig
    Server      ServerConfig
    Logging     LoggingConfig
}
```

Current sections include:

## Application

| Property | Description |
|----------|-------------|
| Name | Application name |
| Version | Current application version |
| Environment | Runtime environment |

---

## Server

| Property | Description |
|----------|-------------|
| Host | Server hostname |
| Port | HTTP server port |

---

## Logging

| Property | Description |
|----------|-------------|
| Level | Logging level |

---

# Configuration Loading

The package uses Viper to perform the following operations:

1. Create a new Viper instance
2. Locate the configuration file
3. Parse the YAML
4. Map the values into Go structures
5. Return a populated Config object

Example:

```go
cfg, err := config.Load()

if err != nil {
    log.Fatal(err)
}
```

---

# Using Configuration

Any package can access configuration through the returned Config object.

Example:

```go
cfg.Server.Port

cfg.Application.Environment

cfg.Logging.Level
```

No package should read configuration directly from YAML files.

---

# Error Handling

The package returns an error when:

- Configuration file is missing
- YAML syntax is invalid
- Configuration cannot be parsed

The application should terminate during startup if configuration loading fails.

---

# Testing

Verify successful configuration loading:

```
go run cmd/server/main.go
```

Expected output

```
====================================
ClusterForge Backend
Version      : 0.1.0
Environment  : development
Host         : localhost
Port         : 8080
Logging      : info
====================================
```

---

## Negative Test Cases

### Missing Configuration File

Rename

```
configs/config.yaml
```

Application startup should fail.

---

### Invalid YAML

Introduce an invalid YAML syntax.

Application startup should fail.

---

# Design Principles

The configuration package follows these principles:

- Single source of truth
- Strong typing
- Fail fast
- No hardcoded configuration
- Simple public interface
- Easy to extend

---

# Current Limitations

The current implementation is intentionally simple.

It does not yet support:

- Environment variables
- Multiple configuration files
- Configuration validation
- Secret Manager integration
- HashiCorp Vault
- Dynamic configuration reload
- Kubernetes ConfigMaps
- Runtime configuration updates

These capabilities will be implemented in future stories.

---

# Future Roadmap

The configuration package will evolve to support:

## Phase 1

- Configuration validation
- Required fields
- Default values

---

## Phase 2

- Environment variable overrides

Example

```
SERVER_PORT=8081
```

---

## Phase 3

Support multiple environments

```
config-development.yaml

config-test.yaml

config-production.yaml
```

---

## Phase 4

Cloud-native configuration

- Kubernetes ConfigMaps
- Kubernetes Secrets
- Google Secret Manager
- Azure Key Vault
- AWS Secrets Manager
- OCI Vault

---

# Architecture

```
                 config.yaml
                      │
                      ▼
               Configuration Package
                      │
                      ▼
                Config Structure
                      │
        ┌─────────────┼─────────────┐
        ▼             ▼             ▼
     HTTP API     Job Engine     Provisioning Engine
                                      │
                           ┌──────────┼──────────┐
                           ▼          ▼          ▼
                          GKE        AKS        EKS
                                      │
                                     OKE
```

---

# Best Practices

- Never hardcode configuration values.
- Always access configuration through the Config object.
- Keep configuration environment-independent.
- Store secrets outside configuration files.
- Validate configuration during application startup.

---

# References

- Viper Documentation

https://github.com/spf13/viper

- Go Project Layout

https://github.com/golang-standards/project-layout

---

# Document History

| Version | Date | Author | Description |
|----------|------|--------|-------------|
| 1.0 | 2026 | Anand Kulkarni | Initial implementation of configuration package |