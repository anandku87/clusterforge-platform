package server

import (
	"encoding/json"
	"net/http"

	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/config"
)

func HealthHandler(w http.ResponseWriter, r *http.Request) {

	response := map[string]string{
		"status": "UP",
	}

	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusOK)

	json.NewEncoder(w).Encode(response)
}

func VersionHandler(cfg *config.Config) http.HandlerFunc {

	return func(w http.ResponseWriter, r *http.Request) {

		response := map[string]string{
			"name":        cfg.Application.Name,
			"version":     cfg.Application.Version,
			"environment": cfg.Application.Environment,
		}

		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusOK)

		json.NewEncoder(w).Encode(response)
	}
}
