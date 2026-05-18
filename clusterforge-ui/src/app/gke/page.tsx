"use client";

import { useEffect, useMemo, useState } from "react";
import { useRouter } from "next/navigation";

type Cluster = {
  id: string;
  name: string;
  status: string;
  region?: string;
  version?: string;
  nodeCount?: number;
  createdAt: string;
};

type ApiResponse = {
  success: boolean;
  clusters: Cluster[];
  message?: string;
};

function getStatusClasses(status: string) {
  switch (status.toLowerCase()) {
    case "running":
      return "bg-emerald-100 text-emerald-800";
    case "failed":
      return "bg-rose-100 text-rose-800";
    default:
      return "bg-amber-100 text-amber-800";
  }
}

export default function GKEDashboard() {
  const router = useRouter();
  const [clusters, setClusters] = useState<Cluster[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [deletingId, setDeletingId] = useState<string | null>(null);

  async function loadClusters() {
    setLoading(true);
    setError(null);

    try {
      const response = await fetch("/api/cluster");
      const result = (await response.json()) as ApiResponse;

      if (!response.ok || !result.success) {
        throw new Error(result.message || "Unable to load clusters");
      }

      setClusters(result.clusters || []);
    } catch (fetchError) {
      console.error("Failed to fetch cluster list:", fetchError);
      setError("Unable to load clusters. Please refresh the page.");
    } finally {
      setLoading(false);
    }
  }

  useEffect(() => {
    loadClusters();
  }, []);

  async function handleDelete(id: string) {
    if (!id) {
      setError("Invalid cluster ID")
      return
    }

    if (!window.confirm("Delete this cluster? This action cannot be undone.")) {
      return
    }

    setDeletingId(id)
    setError(null)

    try {
      console.log("Deleting cluster", id)
      const response = await fetch(`/api/cluster/${encodeURIComponent(id)}`, {
        method: "DELETE",
      })
      const result = await response.json()

      if (!response.ok || !result.success) {
        throw new Error(result.message || "Failed to delete cluster")
      }

      console.log("Cluster deleted:", id)
      await loadClusters()
    } catch (deleteError) {
      console.error("Cluster delete failed:", deleteError)
      setError("Unable to delete cluster. Please try again.")
    } finally {
      setDeletingId(null)
    }
  }

  const totalNodes = useMemo(
    () => clusters.reduce((sum, cluster) => sum + (cluster.nodeCount ?? 0), 0),
    [clusters]
  );

  const regionCount = useMemo(
    () => new Set(clusters.map((cluster) => cluster.region).filter(Boolean)).size,
    [clusters]
  );

  return (
    <main className="min-h-screen bg-gray-50 p-8">
      <div className="flex flex-col gap-6 lg:flex-row lg:items-center lg:justify-between mb-8">
        <div>
          <h1 className="text-2xl font-bold">GKE Dashboard</h1>
          <p className="text-gray-500 text-sm">
            Manage your Google Kubernetes Engine clusters
          </p>
        </div>

        <button
          onClick={() => router.push("/gke/create")}
          className="inline-flex items-center justify-center rounded-lg bg-black px-5 py-3 text-sm font-semibold text-white transition hover:bg-slate-900"
        >
          + Create New Cluster
        </button>
      </div>

      <div className="grid gap-6 md:grid-cols-3 mb-10">
        <div className="rounded-3xl bg-white p-6 shadow-sm ring-1 ring-slate-200">
          <p className="text-sm text-gray-500">Total Clusters</p>
          <p className="mt-3 text-3xl font-semibold text-slate-900">{clusters.length}</p>
        </div>

        <div className="rounded-3xl bg-white p-6 shadow-sm ring-1 ring-slate-200">
          <p className="text-sm text-gray-500">Active Nodes</p>
          <p className="mt-3 text-3xl font-semibold text-slate-900">{totalNodes}</p>
        </div>

        <div className="rounded-3xl bg-white p-6 shadow-sm ring-1 ring-slate-200">
          <p className="text-sm text-gray-500">Regions</p>
          <p className="mt-3 text-3xl font-semibold text-slate-900">{regionCount}</p>
        </div>
      </div>

      {loading ? (
        <div className="rounded-3xl bg-white p-10 text-center shadow-sm ring-1 ring-slate-200">
          <p className="text-lg font-medium text-slate-900">Loading clusters...</p>
        </div>
      ) : error ? (
        <div className="rounded-3xl bg-rose-50 p-10 text-center shadow-sm ring-1 ring-rose-200">
          <p className="text-lg font-medium text-rose-900">{error}</p>
        </div>
      ) : clusters.length === 0 ? (
        <div className="rounded-3xl bg-white p-10 text-center shadow-sm ring-1 ring-slate-200">
          <h2 className="text-xl font-semibold text-slate-900">No clusters found</h2>
          <p className="mt-2 text-sm text-slate-500">
            Create your first Kubernetes cluster to populate the dashboard.
          </p>

          <button
            onClick={() => router.push("/gke/create")}
            className="mt-6 inline-flex items-center justify-center rounded-lg bg-black px-6 py-3 text-sm font-semibold text-white transition hover:bg-slate-900"
          >
            Create Cluster
          </button>
        </div>
      ) : (
        <div className="grid gap-6 xl:grid-cols-2">
          {clusters.map((cluster) => (
            <div
              key={cluster.id}
              className="rounded-3xl bg-white p-6 shadow-sm ring-1 ring-slate-200"
            >
              <div className="flex flex-col gap-4 sm:flex-row sm:items-start sm:justify-between">
                <div>
                  <p className="text-lg font-semibold text-slate-900">{cluster.name}</p>
                  <p className="mt-2 text-sm text-slate-500">{cluster.region ?? "Unknown region"}</p>
                </div>

                <span
                  className={`inline-flex items-center rounded-full px-3 py-1 text-sm font-medium ${getStatusClasses(cluster.status)}`}
                >
                  {cluster.status}
                </span>
              </div>

              <div className="mt-6 grid gap-4 sm:grid-cols-2">
                <div className="rounded-2xl bg-slate-50 p-4">
                  <p className="text-xs uppercase tracking-wide text-slate-500">Kubernetes Version</p>
                  <p className="mt-2 text-sm font-semibold text-slate-900">{cluster.version ?? "—"}</p>
                </div>
                <div className="rounded-2xl bg-slate-50 p-4">
                  <p className="text-xs uppercase tracking-wide text-slate-500">Node Count</p>
                  <p className="mt-2 text-sm font-semibold text-slate-900">{cluster.nodeCount ?? 0}</p>
                </div>
              </div>

              <div className="mt-6 rounded-2xl bg-slate-50 p-4 text-sm text-slate-600">
                Created on {new Date(cluster.createdAt).toLocaleDateString()}
              </div>

              <div className="mt-4 flex justify-end">
                <button
                  type="button"
                  onClick={() => handleDelete(cluster.id)}
                  disabled={deletingId === cluster.id}
                  className="inline-flex items-center justify-center rounded-lg border border-rose-200 bg-white px-4 py-2 text-sm font-semibold text-rose-700 transition hover:bg-rose-50 disabled:cursor-not-allowed disabled:opacity-50"
                >
                  {deletingId === cluster.id ? "Deleting..." : "Delete"}
                </button>
              </div>
            </div>
          ))}
        </div>
      )}
    </main>
  );
}
