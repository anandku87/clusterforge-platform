package main

import (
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

	if err := srv.Start(); err != nil {
		config.Logger.Fatal("Failed to start HTTP server",
			zap.Error(err),
		)
	}
}