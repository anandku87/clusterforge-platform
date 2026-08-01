package main

import (
	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/config"
	"go.uber.org/zap"
)

func main() {

	cfg, err := config.Load()
	if err != nil {
		panic(err)
	}

	err = config.InitLogger(cfg.Logging)
	if err != nil {
		panic(err)
	}

	defer config.Logger.Sync()

	// Startup message
	config.Logger.Info("ClusterForge Backend Starting",
		zap.String("version", cfg.Application.Version),
		zap.String("environment", cfg.Application.Environment),
	)

	// Application details
	config.Logger.Info("Application Information",
		zap.String("name", cfg.Application.Name),
		zap.String("version", cfg.Application.Version),
		zap.String("environment", cfg.Application.Environment),
		zap.String("logLevel", cfg.Logging.Level),
	)

	// Server configuration
	config.Logger.Info("Server Configuration",
		zap.String("host", cfg.Server.Host),
		zap.Int("port", cfg.Server.Port),
	)
}