package config

import "github.com/spf13/viper"

type Config struct {
	Server struct {
		Port int
	}

	Application struct {
		Name        string
		Version     string
		Environment string
	}

	Logging struct {
		Level string
	}
}

func LoadConfig() (*Config, error) {

	viper.SetConfigName("config")
	viper.SetConfigType("yaml")
	viper.AddConfigPath("./configs")

	err := viper.ReadInConfig()
	if err != nil {
		return nil, err
	}

	var cfg Config

	err = viper.Unmarshal(&cfg)

	return &cfg, err
}
