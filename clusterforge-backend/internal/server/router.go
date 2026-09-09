package server

import (
	"net/http"

	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/api/routes"
	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/config"
)

func NewRouter(cfg *config.Config) http.Handler {
	mux := http.NewServeMux()

	// Existing backend endpoints
	mux.HandleFunc("/health", HealthHandler)
	mux.Handle("/version", VersionHandler(cfg))

	// Versioned API routes
	routes.Register(mux)

	return mux
}
