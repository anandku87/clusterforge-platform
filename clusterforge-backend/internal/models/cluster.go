package models

// ClusterCreateRequest represents a request to create a cluster.
type ClusterCreateRequest struct {
	Name        string `json:"name"`
	Environment string `json:"environment"`
	Region      string `json:"region"`
}

// ClusterCreateResponse represents the response returned after
// accepting a cluster creation request.
type ClusterCreateResponse struct {
	ID     string `json:"id"`
	Name   string `json:"name"`
	Status string `json:"status"`
}
