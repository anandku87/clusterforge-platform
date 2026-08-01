package main

import (
	"fmt"

	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/config"
)

func main() {

	cfg, err := config.LoadConfig()
	if err != nil {
		panic(err)
	}

	err = config.InitLogger()
	if err != nil {
		panic(err)
	}

	defer config.Logger.Sync()

	fmt.Println("===================================")
	fmt.Println(cfg.Application.Name)
	fmt.Println("Version:", cfg.Application.Version)
	fmt.Println("Environment:", cfg.Application.Environment)
	fmt.Println("===================================")
}
