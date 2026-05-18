import { NextResponse } from "next/server";
import { v4 as uuidv4 } from "uuid";

import { saveCluster, updateClusterStatus } from "@/lib/clusterStore";

export async function POST(req: Request) {
  try {
    const body = await req.json();
    console.log("POST /api/cluster/create request body:", body);

    const cluster = {
      ...body,
      id: uuidv4(),
      createdAt: new Date().toISOString(),
      status: "Provisioning",
    };

    const savedCluster = saveCluster(cluster);
    console.log("Cluster persisted:", savedCluster);
    console.log("Simulated provisioning scheduled for cluster", savedCluster.id);

    setTimeout(() => {
      try {
        console.log("Provisioning started for cluster", savedCluster.id);
        const updatedCluster = updateClusterStatus(savedCluster.id, "Running");
        console.log(
          "Provisioning completed for cluster",
          savedCluster.id,
          "status updated to",
          updatedCluster.status
        );
      } catch (provisionError) {
        console.error(
          "Provisioning simulation failed for cluster",
          savedCluster.id,
          provisionError
        );
      }
    }, 7000);

    return NextResponse.json({
      success: true,
      message: "Cluster request saved successfully",
      cluster: savedCluster,
    });
  } catch (error) {
    console.error("Error saving cluster:", error);

    return NextResponse.json(
      {
        success: false,
        message: "Failed to save cluster",
      },
      { status: 500 }
    );
  }
}
