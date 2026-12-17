# Cloud platform engineering

Build an Azure Kubernetes Service cluster with Terraform, install an internal web service with Helm and check the HTTP response from inside Kubernetes.

**Lab 01 · AKS and Helm**  |  Hands-on sandbox  |  Azure resources incur charges

## How it fits together

```mermaid
flowchart TD
  A[Terraform root] --> B[Reusable AKS module]
  B --> C[Resource group and single-node AKS]
  D[Local Bash or Azure Pipelines] --> E[Helm release]
  C --> E
  E --> F[ClusterIP service]
  G[Helm test pod] -->|HTTP GET| F
  F --> H[Unprivileged NGINX pod]
```

## Start here

1. Read the [deployment guide](solutions/aks/README.md) for permissions, cost, deployment and clean-up.
2. Inspect the [Terraform module](modules/aks/README.md) and [Helm chart](charts/hello/README.md).
3. Try the [Azure DevOps pipeline](pipelines/aks.yml) against your lab cluster.

The example uses a public Kubernetes API endpoint, local cluster accounts and a single node. The web service is internal. Use an isolated learning subscription. This configuration is unsuitable for production.

## Verification

Live Azure deployment and pipeline execution remain unverified. Run the checks in the deployment guide before relying on the example.

## Contributing

Branch from main, keep changes focused and open a pull request. Include the problem, test commands, results, cost impact and clean-up steps. Use fictional identifiers. Never submit state, plans, credentials, private infrastructure details or customer material. Report sensitive findings privately to the maintainer.

## Further reading

[Terraform on Azure](https://learn.microsoft.com/azure/aks/learn/quick-kubernetes-deploy-terraform) · [Helm tests](https://helm.sh/docs/topics/chart_tests/) · [Azure CLI task](https://learn.microsoft.com/azure/devops/pipelines/tasks/reference/azure-cli-v2)
