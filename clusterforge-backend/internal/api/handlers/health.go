package handlers

import (
	"net/http"

	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/api/response"
)

func Health(w http.ResponseWriter, r *http.Request) {
	response.Success(w, http.StatusOK, map[string]string{
		"status": "UP",
	})
}
