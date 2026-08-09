package server

import (
	"net/http"

	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/config"
)

func NewRouter(cfg *config.Config) *http.ServeMux {

	mux := http.NewServeMux()

	mux.HandleFunc("/health", HealthHandler)
	mux.HandleFunc("/version", VersionHandler(cfg))

	return mux
}
