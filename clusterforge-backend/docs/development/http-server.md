server.go

Responsible for:

Creating the HTTP server
Configuring the server address
Attaching the HTTP router
Starting the HTTP server
Gracefully shutting down the HTTP server
router.go

Responsible for:

Creating the HTTP router
Registering application endpoints
handlers.go

Contains HTTP request handlers.

Server Configuration

The HTTP server obtains its configuration from the ClusterForge Configuration Package.

Example:

server:
  host: localhost
  port: 8080

The server address is constructed dynamically using the configured host and port.

The application does not hardcode the server address inside the HTTP server implementation.

Server Startup

The HTTP server is started from:

cmd/server/main.go

The startup sequence is:

Load application configuration.
Initialize the logger.
Create the HTTP server using server.New(cfg).
Register the configured router.
Start the HTTP server.
Log server startup information.

Example:

srv := server.New(cfg)

config.Logger.Info("HTTP Server Starting",
    zap.String("address", cfg.Server.Host),
    zap.Int("port", cfg.Server.Port),
)

go func() {
    if err := srv.Start(); err != nil && !errors.Is(err, http.ErrServerClosed) {
        config.Logger.Error("Failed to start HTTP server",
            zap.Error(err),
        )
    }
}()
HTTP Router

The server currently uses Go's standard http.ServeMux.

Routes are registered in:

internal/server/router.go

Current routes:

Method	Endpoint	Purpose
GET	/health	Returns backend health status
GET	/version	Returns application information
Health Endpoint
Request
GET /health
Purpose

The health endpoint provides a simple indication that the backend service is running.

It will eventually be used by:

Kubernetes health probes
Load balancers
Monitoring systems
Platform health checks
Response

HTTP Status:

200 OK

Response:

{
  "status": "UP"
}
Test
curl http://localhost:8080/health

Expected:

{"status":"UP"}
Version Endpoint
Request
GET /version
Purpose

The version endpoint exposes basic application information.

It can be used by:

Frontend applications
CI/CD validation
Support teams
Deployment verification
Troubleshooting
Response

HTTP Status:

200 OK

Example:

{
  "name": "ClusterForge Backend",
  "version": "0.1.0",
  "environment": "development"
}

The response values are loaded from the application configuration.

Test
curl http://localhost:8080/version
Graceful Shutdown

The ClusterForge backend supports graceful HTTP server shutdown.

Graceful shutdown is required so the application can safely terminate without abruptly interrupting active HTTP requests.

The server handles:

SIGINT
SIGTERM

SIGINT is normally received when the developer presses Ctrl+C.

SIGTERM is commonly used by container runtimes and Kubernetes when terminating a running application.

Shutdown Flow

The shutdown lifecycle is:

Application Running
        |
        v
HTTP Server Listening
        |
        v
Receive SIGINT / SIGTERM
        |
        v
Log Shutdown Signal
        |
        v
Stop Accepting New Requests
        |
        v
Allow Active Requests to Complete
        |
        v
HTTP Server Shutdown
        |
        v
Application Exit
Shutdown Timeout

The server uses a 10-second timeout for graceful shutdown.

The timeout prevents the application from waiting indefinitely for an active request to complete.

The shutdown context is created using:

ctx, cancel := context.WithTimeout(
    context.Background(),
    10*time.Second,
)
defer cancel()

The HTTP server is then shut down using:

s.httpServer.Shutdown(ctx)
Signal Handling

The application listens for operating system termination signals:

signal.Notify(
    signalChan,
    syscall.SIGINT,
    syscall.SIGTERM,
)

The application waits for a signal:

<-signalChan

Once a signal is received, the application logs the event and starts graceful shutdown.

Handling http.ErrServerClosed

When http.Server.Shutdown() is called, the running HTTP server returns:

http.ErrServerClosed

This is expected behavior during normal shutdown and is not treated as an application failure.

The server checks for this condition:

if err := srv.Start(); err != nil && !errors.Is(err, http.ErrServerClosed) {
    config.Logger.Error("Failed to start HTTP server",
        zap.Error(err),
    )
}

This prevents normal shutdown from producing a misleading fatal error.

Graceful Shutdown Logging

When a shutdown signal is received, the application logs:

Shutdown signal received

After successful shutdown:

HTTP Server stopped

Unexpected server errors are logged separately.

This allows normal shutdown and actual server failures to be distinguished in application logs.

Complete Server Lifecycle

The current HTTP server lifecycle is:

                    Application Start
                           |
                           v
                  Load Configuration
                           |
                           v
                    Initialize Logger
                           |
                           v
                    Create HTTP Server
                           |
                           v
                     Create Router
                           |
                           v
                    Register Routes
                           |
                           v
                  Start HTTP Server
                           |
                           v
                    Serve Requests
                           |
                    SIGINT / SIGTERM
                           |
                           v
                  Shutdown Signal Received
                           |
                           v
                 Graceful HTTP Shutdown
                           |
                           v
                    Server Stopped
                           |
                           v
                    Clean Application Exit
Current Request Flow
Client
   |
   v
HTTP Server (:8080)
   |
   v
Router
   |
   +-------------------+
   |                   |
   v                   v
/health             /version
   |                   |
   v                   v
HealthHandler     VersionHandler
Verification

The HTTP server was verified using:

go fmt ./...
go build ./...

The application was started using:

go run cmd/server/main.go
Health Endpoint
curl http://localhost:8080/health

Expected:

{"status":"UP"}
Version Endpoint
curl http://localhost:8080/version

Expected response contains:

Application name
Application version
Application environment
Graceful Shutdown

The server was tested by pressing:

Ctrl+C

Expected behavior:

Shutdown signal received
HTTP Server stopped

The application exits cleanly without:

exit status 1

The expected:

http: Server closed

condition is handled internally and is not treated as a fatal error.

Current Implementation

The current HTTP server implementation consists of:

internal/server/
├── server.go
├── router.go
└── handlers.go

The implementation currently supports:

HTTP server creation
Configurable host and port
Centralized route registration
Health endpoint
Version endpoint
Structured startup logging
SIGINT handling
SIGTERM handling
Graceful HTTP server shutdown
Shutdown timeout
Clean application termination
Current Status
CF-101.6 – HTTP Server Framework
Capability	Status
HTTP server package	Completed
Router	Completed
Health endpoint	Completed
Version endpoint	Completed
Server startup	Completed
Configuration integration	Completed
Structured startup logging	Completed
SIGINT handling	Completed
SIGTERM handling	Completed
Graceful shutdown	Completed
Shutdown timeout	Completed
Clean application exit	Completed
CF-101.8 – Graceful HTTP Server Shutdown

Status: Completed

Implemented:

Signal handling
Graceful HTTP shutdown
Shutdown timeout
Structured shutdown logging
Expected http.ErrServerClosed handling
Clean application termination