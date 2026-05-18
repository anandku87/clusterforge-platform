import { NextResponse } from "next/server"

import { getClusters } from "@/lib/clusterStore"

export async function GET() {
  try {
    const clusters = getClusters()
    console.log("GET /api/cluster returned", clusters.length, "clusters")

    return NextResponse.json({
      success: true,
      clusters,
    })
  } catch (error) {
    console.error("Error reading clusters:", error)

    return NextResponse.json(
      {
        success: false,
        clusters: [],
        message: "Unable to read cluster data",
      },
      { status: 500 }
    )
  }
}
