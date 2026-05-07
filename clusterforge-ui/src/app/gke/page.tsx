"use client";

import { useRouter } from "next/navigation";

export default function GKEDashboard() {
  const router = useRouter();

  return (
    <main className="min-h-screen bg-gray-50 p-8">

      {/* Header */}
      <div className="flex justify-between items-center mb-8">
        <div>
          <h1 className="text-2xl font-bold">GKE Dashboard</h1>
          <p className="text-gray-500 text-sm">
            Manage your Google Kubernetes Engine clusters
          </p>
        </div>

        <button
          onClick={() => router.push("/gke/create")}
          className="bg-black text-white px-4 py-2 rounded-lg"
        >
          + Create New Cluster
        </button>
      </div>

      {/* Stats Section */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6 mb-10">

        <div className="bg-white p-6 rounded-xl shadow">
          <p className="text-gray-500 text-sm">Total Clusters</p>
          <h2 className="text-2xl font-bold mt-2">0</h2>
        </div>

        <div className="bg-white p-6 rounded-xl shadow">
          <p className="text-gray-500 text-sm">Active Nodes</p>
          <h2 className="text-2xl font-bold mt-2">0</h2>
        </div>

        <div className="bg-white p-6 rounded-xl shadow">
          <p className="text-gray-500 text-sm">Regions</p>
          <h2 className="text-2xl font-bold mt-2">0</h2>
        </div>

      </div>

      {/* Empty State */}
      <div className="bg-white p-10 rounded-xl shadow text-center">
        <h3 className="text-lg font-semibold">No clusters found</h3>
        <p className="text-gray-500 mt-2">
          Get started by creating your first Kubernetes cluster
        </p>

        <button
          onClick={() => router.push("/gke/create")}
          className="mt-6 bg-black text-white px-6 py-2 rounded-lg"
        >
          Create Cluster
        </button>
      </div>

    </main>
  );
}