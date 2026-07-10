# CST8918 - DevOps: Infrastructure as Code
# Hybrid Activity 09: Azure Kubernetes Service (AKS) with Terraform

**Student:** Khalid Amchat   
**Date:** July 2026

---

# Objective

The objective of this lab is to provision an Azure Kubernetes Service (AKS) cluster using Terraform, connect to the cluster using `kubectl`, deploy a sample multi-container application, verify that the application is accessible through an Azure Load Balancer, and manage the infrastructure following Infrastructure as Code (IaC) principles.

---

# Technologies Used

- Terraform
- Microsoft Azure
- Azure Kubernetes Service (AKS)
- Kubernetes
- kubectl
- Azure CLI
- Git & GitHub

---

# Terraform Configuration

The following Azure resources were deployed:

- Resource Group
- Azure Kubernetes Service (AKS)
- System Assigned Managed Identity
- Default Node Pool
- Autoscaling enabled
- Kubernetes kubeconfig output

### AKS Configuration

| Setting | Value |
|---------|------|
| Region | Canada Central |
| VM Size | Standard_B4as |
| Autoscaling | Enabled |
| Minimum Nodes | 1 |
| Maximum Nodes | 3 |
| Identity | System Assigned |

---

# Deployment Steps

## Initialize Terraform

```bash
terraform init
terraform validate
terraform plan
```

---

## Deploy Infrastructure

```bash
terraform apply
```

Terraform successfully created:

- Resource Group
- AKS Cluster
- Node Pool
- Managed Identity

---

## Generate kubeconfig

```bash
terraform output -raw kube_config > kubeconfig
export KUBECONFIG=$PWD/kubeconfig
```

---

## Verify Cluster

```bash
kubectl cluster-info
kubectl get nodes
```

The cluster was successfully connected and the Kubernetes node reached the **Ready** state.

---

## Deploy the Sample Application

```bash
kubectl apply -f sample-app.yaml
```

Verify resources:

```bash
kubectl get pods
kubectl get services
kubectl get deployments
```

After deployment, all pods entered the **Running** state.

---

## Access the Application

Retrieve the external IP:

```bash
kubectl get service store-front
```

Open the application:

```
http://<EXTERNAL-IP>
```

The sample Store Front application loaded successfully through the Azure Load Balancer.

---

# Verification

The following items were successfully verified:

- Terraform deployment completed successfully
- AKS cluster created
- Kubernetes node available
- All application pods running
- Kubernetes services created
- Store Front accessible from a public IP

---

# Cleanup

Delete the application:

```bash
kubectl delete -f sample-app.yaml
```

Destroy the infrastructure:

```bash
terraform destroy
```

---

# Conclusion

This lab demonstrated how Terraform can be used to provision an Azure Kubernetes Service cluster and deploy a multi-container Kubernetes application. The infrastructure was fully managed as code, the Kubernetes cluster was successfully configured, and the application was exposed publicly using an Azure Load Balancer.

