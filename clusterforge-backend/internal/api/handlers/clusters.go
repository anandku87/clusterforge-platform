package handlers

import (
	"encoding/json"
	"net/http"
	"strings"

	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/api/response"
	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/api/validation"
	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/models"
)

func CreateCluster(w http.ResponseWriter, r *http.Request) {
	var request models.ClusterCreateRequest

	if err := json.NewDecoder(r.Body).Decode(&request); err != nil {
		response.Error(
			w,
			http.StatusBadRequest,
			"INVALID_REQUEST",
			"Invalid request body",
		)
		return
	}

	if validationError := validation.ValidateClusterCreateRequest(request); validationError != "" {
		response.Error(
			w,
			http.StatusBadRequest,
			"VALIDATION_ERROR",
			validationError,
		)
		return
	}

	clusterResponse := models.ClusterCreateResponse{
		ID:     "pending",
		Name:   request.Name,
		Status: "PENDING",
	}

	response.Success(
		w,
		http.StatusAccepted,
		clusterResponse,
	)
}

func GetCluster(w http.ResponseWriter, r *http.Request) {
	clusterID := strings.TrimPrefix(r.URL.Path, "/api/v1/clusters/")

	if clusterID == "" {
		response.Error(
			w,
			http.StatusBadRequest,
			"INVALID_CLUSTER_ID",
			"Cluster ID is required",
		)
		return
	}

	clusterResponse := models.ClusterCreateResponse{
		ID:     clusterID,
		Name:   "dev-cluster",
		Status: "PENDING",
	}

	response.Success(
		w,
		http.StatusOK,
		clusterResponse,
	)
}
