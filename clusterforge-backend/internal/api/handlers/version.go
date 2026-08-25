package handlers

import (
	"net/http"

	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/api/response"
)

func Version(w http.ResponseWriter, r *http.Request) {
	response.Success(w, http.StatusOK, map[string]string{
		"version": "0.1.0",
	})
}
