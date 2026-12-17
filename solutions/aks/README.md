# Deploy a web service on AKS

Use Bash or Azure Cloud Shell, Terraform 1.6+ (1.x), Azure CLI, kubectl and Helm 3. Use a disposable subscription with the relevant providers registered and permission to create resource groups and AKS. Check regional VM quota first. Compute, disks, networking and data transfer can incur charges until removed.

## 1. Provision

Run from the repository root. Log in with az login first if needed. Check the selected subscription carefully. The root defaults to demo and uksouth. Set TF_VAR_prefix or TF_VAR_location before planning to override them and retain these values for clean-up.

```bash
az account show --query name -o tsv
export ARM_SUBSCRIPTION_ID="$(az account show --query id -o tsv)"
cd solutions/aks
terraform init
terraform validate
terraform plan -out=lab.tfplan
terraform apply lab.tfplan
terraform output
```

Review the plan before applying it. Keep the working directory and its local state on protected storage. State and plans may contain cluster credentials. Never commit them. Terraform manages the infrastructure locally. The pipeline only manages the Helm release.

## 2. Deploy and test

Stay in solutions/aks. Use either the local command or the pipeline below.

```bash
bash deploy.sh "$(terraform output -raw group)" "$(terraform output -raw name)"
```

Expect a successful rollout and a passing HTTP test. The script uses a temporary kubeconfig and removes it on exit. For inspection use az aks get-credentials with the two output values as --resource-group and --name, then follow the [chart guide](../../charts/hello/README.md).

## 3. Run from Azure DevOps

Create an Azure Resource Manager service connection using workload identity federation for the lab subscription. Name it sc-aks-lab. Grant its identity permission to retrieve cluster user credentials on this lab cluster. Local AKS accounts in this example are privileged. Restrict access to trusted maintainers and authorise only this pipeline.

In Azure Pipelines choose New pipeline, GitHub, your repository, Existing Azure Pipelines YAML file, then /pipelines/aks.yml on main. Save and run manually. Set group and cluster to the Terraform outputs if using a custom prefix. Use a trusted branch only. The hosted Ubuntu agent needs outbound access to the API server.

## 4. Diagnose or remove

For missing credentials check the connection scope and active subscription. For pending pods check node capacity. For image pull errors check registry access. Use kubectl get events -n sandbox and helm history hello -n sandbox with the lab context. A failed Helm upgrade rolls back automatically. A failed post-deployment test needs manual review.

From solutions/aks with the same state and subscription, run the following. Review the destroy plan before confirming. This removes the whole lab including workloads.

```bash
terraform plan -destroy
terraform destroy
```

Verify the lab groups are gone in Azure. Remove any dedicated pipeline and service connection separately.
