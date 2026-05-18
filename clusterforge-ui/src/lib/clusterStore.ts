import fs from "fs"
import path from "path"
import { v4 as uuidv4 } from "uuid"

const dataDirectory = path.join(process.cwd(), "data")
const datastorePath = path.join(dataDirectory, "clusters.json")

export type ClusterRequest = {
  name: string
  project?: string
  provider?: string
  region?: string
  zone?: string
  version?: string
  mode?: string
  machineType?: string
  nodeCount?: number
  autoscaling?: boolean
  minNodes?: number
  maxNodes?: number
  diskSize?: number
  [key: string]: unknown
}

export type ClusterRecord = ClusterRequest & {
  id: string
  createdAt: string
  status: string
}

function ensureDataStore() {
  if (!fs.existsSync(dataDirectory)) {
    fs.mkdirSync(dataDirectory, { recursive: true })
  }

  if (!fs.existsSync(datastorePath)) {
    fs.writeFileSync(datastorePath, JSON.stringify([], null, 2), "utf-8")
  }
}

function readDataStore(): ClusterRecord[] {
  try {
    ensureDataStore()
    const fileContent = fs.readFileSync(datastorePath, "utf-8")
    const data = JSON.parse(fileContent)

    if (!Array.isArray(data)) {
      throw new Error("Cluster datastore content is not an array")
    }

    return data as ClusterRecord[]
  } catch (error) {
    throw new Error(`Failed to read cluster datastore: ${(error as Error).message}`)
  }
}

function writeDataStore(clusters: ClusterRecord[]) {
  try {
    fs.writeFileSync(datastorePath, JSON.stringify(clusters, null, 2), "utf-8")
    console.log(`Cluster datastore updated: ${datastorePath}`)
  } catch (error) {
    throw new Error(`Failed to write cluster datastore: ${(error as Error).message}`)
  }
}

export function getClusters(): ClusterRecord[] {
  return readDataStore()
}

export function saveCluster(cluster: ClusterRequest | Partial<ClusterRecord>): ClusterRecord {
  const clusters = readDataStore()
  const newCluster: ClusterRecord = {
    ...cluster,
    id: typeof cluster.id === "string" ? cluster.id : uuidv4(),
    createdAt:
      typeof cluster.createdAt === "string"
        ? cluster.createdAt
        : new Date().toISOString(),
    status: typeof cluster.status === "string" ? cluster.status : "Provisioning",
  }

  clusters.push(newCluster)
  writeDataStore(clusters)
  console.log("saveCluster: persisted cluster", newCluster.id)

  return newCluster
}

export function updateClusterStatus(id: string, status: string): ClusterRecord {
  const clusters = readDataStore()
  const index = clusters.findIndex((cluster) => cluster.id === id)

  if (index === -1) {
    throw new Error(`Cluster not found: ${id}`)
  }

  clusters[index] = {
    ...clusters[index],
    status,
  }

  writeDataStore(clusters)
  console.log(`updateClusterStatus: ${id} -> ${status}`)

  return clusters[index]
}

export function deleteCluster(id: string): void {
  const clusters = readDataStore()
  const filteredClusters = clusters.filter((cluster) => cluster.id !== id)

  if (filteredClusters.length === clusters.length) {
    throw new Error(`Cluster not found: ${id}`)
  }

  writeDataStore(filteredClusters)
  console.log(`deleteCluster: removed cluster ${id}`)
}
