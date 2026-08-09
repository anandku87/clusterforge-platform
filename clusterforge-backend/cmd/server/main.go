package main

import (
	"errors"
	"net/http"
	"os"
	"os/signal"
	"syscall"

	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/config"
	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/server"

	"go.uber.org/zap"
)

func main() {

	// Load application configuration
	cfg, err := config.Load()
	if err != nil {
		panic(err)
	}

	// Initialize logger
	err = config.InitLogger(cfg.Logging)
	if err != nil {
		panic(err)
	}
	defer config.Logger.Sync()

	// Startup logging
	config.Logger.Info("ClusterForge Backend Starting",
		zap.String("version", cfg.Application.Version),
		zap.String("environment", cfg.Application.Environment),
	)

	config.Logger.Info("Application Information",
		zap.String("name", cfg.Application.Name),
		zap.String("version", cfg.Application.Version),
		zap.String("environment", cfg.Application.Environment),
		zap.String("logLevel", cfg.Logging.Level),
	)

	config.Logger.Info("Server Configuration",
		zap.String("host", cfg.Server.Host),
		zap.Int("port", cfg.Server.Port),
	)

	// Create HTTP server
	srv := server.New(cfg)

	// Start HTTP server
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

	// Wait for termination signal
	signalChan := make(chan os.Signal, 1)

	signal.Notify(
		signalChan,
		syscall.SIGINT,
		syscall.SIGTERM,
	)

	<-signalChan

	config.Logger.Info("Shutdown signal received")

	// Gracefully shutdown HTTP server
	if err := srv.Shutdown(); err != nil {
		config.Logger.Error("HTTP server shutdown failed",
			zap.Error(err),
		)

		return
	}

	config.Logger.Info("HTTP Server stopped")
}
