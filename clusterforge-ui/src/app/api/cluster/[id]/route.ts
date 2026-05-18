import { NextResponse } from "next/server"

import { deleteCluster } from "@/lib/clusterStore"

export async function DELETE(
  req: Request,
  context: { params?: { id?: string } }
) {
  const id =
    context?.params?.id ??
    new URL(req.url).pathname.split("/").filter(Boolean).pop()

  if (!id) {
    console.error("DELETE /api/cluster: missing cluster id", { url: req.url, params: context?.params })
    return NextResponse.json(
      { success: false, message: "Cluster id is required" },
      { status: 400 }
    )
  }

  try {
    console.log("DELETE /api/cluster/", id)
    deleteCluster(id)

    return NextResponse.json({
      success: true,
      message: "Cluster deleted successfully",
      id,
    })
  } catch (error) {
    console.error("Error deleting cluster:", error)

    return NextResponse.json(
      {
        success: false,
        message: (error as Error).message || "Failed to delete cluster",
      },
      { status: 500 }
    )
  }
}
