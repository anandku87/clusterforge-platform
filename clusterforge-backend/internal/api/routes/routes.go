package routes

import (
	"net/http"

	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/api/handlers"
)

func Register(mux *http.ServeMux) {
	mux.HandleFunc("/api/v1/health", handlers.Health)
	mux.HandleFunc("/api/v1/version", handlers.Version)
	mux.HandleFunc("/api/v1/clusters", handlers.CreateCluster)
	mux.HandleFunc("/api/v1/clusters/", handlers.GetCluster)
}
