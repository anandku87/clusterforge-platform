"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";

export default function CreateCluster() {
  const router = useRouter();

  const [step, setStep] = useState(1);

  const [form, setForm] = useState({
    name: "",
    project: "",
    region: "",
    zone: "",
    version: "",
    mode: "standard",

    machineType: "e2-medium",
    nodeCount: 3,
    autoscaling: false,
    minNodes: 1,
    maxNodes: 3,
    diskSize: 50,
  });

  const handleChange = (e: any) => {
    const { name, value, type, checked } = e.target;

    setForm({
      ...form,
      [name]:
        type === "checkbox"
          ? checked
          : type === "number"
          ? Number(value)
          : value,
    });
  };

  return (
    <main className="min-h-screen bg-gray-50 p-8">
      {/* Header */}
      <div className="mb-8">
        <h1 className="text-2xl font-bold">Create GKE Cluster</h1>
        <p className="text-gray-500 text-sm">
          {step === 1 && "Step 1: Basic Configuration"}
          {step === 2 && "Step 2: Node Configuration"}
          {step === 3 && "Step 3: Review & Confirm"}
        </p>
      </div>

      <div className="bg-white p-8 rounded-xl shadow max-w-3xl">

        {/* ================= STEP 1 ================= */}
        {step === 1 && (
          <>
            <input
              name="name"
              value={form.name}
              onChange={handleChange}
              placeholder="Cluster Name"
              className="input"
            />

            <input
              name="project"
              value={form.project}
              onChange={handleChange}
              placeholder="Project ID"
              className="input mt-4"
            />

            <select
              name="region"
              value={form.region}
              onChange={handleChange}
              className="input mt-4"
            >
              <option value="">Select Region</option>
              <option value="asia-south1">asia-south1</option>
              <option value="us-central1">us-central1</option>
            </select>

            <select
              name="zone"
              value={form.zone}
              onChange={handleChange}
              className="input mt-4"
            >
              <option value="">Select Zone</option>
              <option value="asia-south1-a">asia-south1-a</option>
              <option value="us-central1-a">us-central1-a</option>
            </select>

            <select
              name="version"
              value={form.version}
              onChange={handleChange}
              className="input mt-4"
            >
              <option value="">Kubernetes Version</option>
              <option value="1.29">1.29</option>
              <option value="1.28">1.28</option>
            </select>

            <div className="mt-4">
              <label>
                <input
                  type="radio"
                  name="mode"
                  value="standard"
                  checked={form.mode === "standard"}
                  onChange={handleChange}
                />{" "}
                Standard
              </label>

              <label className="ml-4">
                <input
                  type="radio"
                  name="mode"
                  value="autopilot"
                  checked={form.mode === "autopilot"}
                  onChange={handleChange}
                />{" "}
                Autopilot
              </label>
            </div>
          </>
        )}

        {/* ================= STEP 2 ================= */}
        {step === 2 && (
          <>
            <div className="mb-4">
              <label className="block text-sm font-medium">Machine Type</label>
              <select
                name="machineType"
                value={form.machineType}
                onChange={handleChange}
                className="input mt-1"
              >
                <option value="e2-medium">e2-medium (2 vCPU, 4GB)</option>
                <option value="e2-standard-4">
                  e2-standard-4 (4 vCPU, 16GB)
                </option>
              </select>
            </div>

            <div className="mb-4">
              <label className="block text-sm font-medium">Node Count</label>
              <input
                type="number"
                name="nodeCount"
                value={form.nodeCount}
                onChange={handleChange}
                className="input mt-1"
              />
            </div>

            <div className="mb-4">
              <label>
                <input
                  type="checkbox"
                  name="autoscaling"
                  checked={form.autoscaling}
                  onChange={handleChange}
                />{" "}
                Enable Autoscaling
              </label>
            </div>

            {form.autoscaling && (
              <div className="grid grid-cols-2 gap-4 mb-4">
                <input
                  type="number"
                  name="minNodes"
                  value={form.minNodes}
                  onChange={handleChange}
                  className="input"
                  placeholder="Min Nodes"
                />
                <input
                  type="number"
                  name="maxNodes"
                  value={form.maxNodes}
                  onChange={handleChange}
                  className="input"
                  placeholder="Max Nodes"
                />
              </div>
            )}

            <div>
              <label className="block text-sm font-medium">
                Disk Size (GB)
              </label>
              <input
                type="number"
                name="diskSize"
                value={form.diskSize}
                onChange={handleChange}
                className="input mt-1"
              />
            </div>
          </>
        )}

        {/* ================= STEP 3 ================= */}
        {step === 3 && (
          <div className="space-y-4 text-sm">
            <h3 className="text-lg font-semibold mb-4">
              Review Configuration
            </h3>

            <div className="grid grid-cols-2 gap-4">
              <div><b>Name:</b> {form.name}</div>
              <div><b>Project:</b> {form.project}</div>
              <div><b>Region:</b> {form.region}</div>
              <div><b>Zone:</b> {form.zone}</div>
              <div><b>Version:</b> {form.version}</div>
              <div><b>Mode:</b> {form.mode}</div>
            </div>

            <hr />

            <div className="grid grid-cols-2 gap-4">
              <div><b>Machine:</b> {form.machineType}</div>
              <div><b>Nodes:</b> {form.nodeCount}</div>
              <div>
                <b>Autoscaling:</b>{" "}
                {form.autoscaling ? "Enabled" : "Disabled"}
              </div>
              <div><b>Disk:</b> {form.diskSize} GB</div>
            </div>

            {form.autoscaling && (
              <div className="grid grid-cols-2 gap-4">
                <div><b>Min Nodes:</b> {form.minNodes}</div>
                <div><b>Max Nodes:</b> {form.maxNodes}</div>
              </div>
            )}
          </div>
        )}

        {/* ================= BUTTONS ================= */}
        <div className="flex justify-between mt-8">
          <button
            onClick={() => {
              if (step === 1) router.push("/gke");
              else setStep(step - 1);
            }}
            className="px-4 py-2 border rounded"
          >
            Back
          </button>

          <button
            onClick={async () => {
              if (step === 1) {
                setStep(2)
                return
              }

              if (step === 2) {
                setStep(3)
                return
              }

              try {
                console.log("Submitting cluster request:", form)
                const response = await fetch("/api/cluster/create", {
                  method: "POST",
                  headers: {
                    "Content-Type": "application/json",
                  },
                  body: JSON.stringify(form),
                })

                const result = await response.json()
                console.log("Cluster create response:", result)

                if (!response.ok || !result.success) {
                  window.alert(
                    result.message || "Cluster creation failed"
                  )
                  return
                }

                window.alert("Cluster created successfully")
                router.push("/gke")
              } catch (error) {
                console.error("Cluster creation error:", error)
                window.alert("Unable to create cluster. Please try again.")
              }
            }}
            className="px-6 py-2 bg-black text-white rounded"
          >
            {step === 3 ? "Confirm & Create" : "Next"}
          </button>
        </div>
      </div>

      {/* Input Styling */}
      <style jsx>{`
        .input {
          width: 100%;
          border: 1px solid #ddd;
          padding: 8px;
          border-radius: 6px;
        }
      `}</style>
    </main>
  );
}