package validation

import (
	"strings"

	"github.com/anandku87/clusterforge-platform/clusterforge-backend/internal/models"
)

func ValidateClusterCreateRequest(request models.ClusterCreateRequest) string {
	if strings.TrimSpace(request.Name) == "" {
		return "Cluster name is required"
	}

	if strings.TrimSpace(request.Environment) == "" {
		return "Cluster environment is required"
	}

	if strings.TrimSpace(request.Region) == "" {
		return "Cluster region is required"
	}

	return ""
}
