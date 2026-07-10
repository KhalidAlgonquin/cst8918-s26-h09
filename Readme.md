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

<img width="1001" height="402" alt="Screenshot 2026-07-09 231441" src="https://github.com/user-attachments/assets/e861f7ee-2b09-4c3b-af0e-0c9448298a86" />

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
<img width="767" height="90" alt="Screenshot 2026-07-09 232808" src="https://github.com/user-attachments/assets/9afd17f2-f432-4911-b104-51ea99313818" />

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
<img width="692" height="132" alt="Screenshot 2026-07-09 232936" src="https://github.com/user-attachments/assets/f9a9df90-6b2c-424e-b2f8-c66a8d2f982d" />

<img width="872" height="175" alt="Screenshot 2026-07-09 233040" src="https://github.com/user-attachments/assets/e04f901d-e590-47a8-a7b5-d7ecb36018ab" />

<img width="1432" height="597" alt="Screenshot 2026-07-09 233305" src="https://github.com/user-attachments/assets/eaccb2f1-e952-48e3-bb25-637a641a92e8" />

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

<img width="1912" height="1067" alt="Screenshot 2026-07-09 232605" src="https://github.com/user-attachments/assets/ef38fcef-4764-4e4d-8c55-d96682bec701" />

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

