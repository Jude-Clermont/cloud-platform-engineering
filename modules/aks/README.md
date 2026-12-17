# AKS sandbox module

Creates a dedicated resource group and one managed cluster. Azure manages the node resource group. Use a unique, short lowercase name and a region with at least two available Dsv5 vCPUs. The module inherits AzureRM 4 from its caller.

| Input | Example | Purpose |
|---|---|---|
| name | demo-aks | Cluster name and DNS prefix |
| location | uksouth | Region for both resources |

Outputs are group and name. See the [root configuration](../../solutions/aks/main.tf) for a complete invocation. Destroy from that root. Keep unrelated resources out of both groups.
