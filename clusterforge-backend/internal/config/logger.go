package config

import (
	"go.uber.org/zap"
)

var Logger *zap.Logger

func InitLogger(cfg LoggingConfig) error {

	var zapConfig zap.Config

	if cfg.Level == "debug" {
		zapConfig = zap.NewDevelopmentConfig()
	} else {
		zapConfig = zap.NewProductionConfig()
	}

	logger, err := zapConfig.Build()
	if err != nil {
		return err
	}

	Logger = logger

	return nil
}
