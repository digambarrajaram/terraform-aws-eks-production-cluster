### Scalable and Secure AWS EKS Infrastructure Automation with Terraform
### Overview

This project provisions a **production-ready Kubernetes cluster** on AWS using **Terraform**. It leverages best practices to create a secure and scalable infrastructure with **EKS, VPC, IAM, Security Groups, and Managed Node Groups**.

---

### Features

- ✅ VPC with public and private subnets across multiple AZs
- ✅ NAT Gateway for secure outbound internet access
- ✅ EKS Cluster (v1.30) with managed node groups
- ✅ IAM roles and policies for worker nodes (EKS Worker Node, CNI, ECR ReadOnly)
- ✅ Security groups with strict ingress/egress rules
- ✅ OIDC provider integration for IRSA
- ✅ Terraform outputs for cluster endpoint, IAM role ARNs, and kubeconfig setup

---

### Architecture

```
   ┌───────────────────────────────┐
   │           AWS VPC             │
   │        10.0.0.0/16            │
   │                               │
   │  ┌───────────────┐            │
   │  │ Public Subnet │───▶ ELB    │
   │  └───────────────┘            │
   │                               │
   │  ┌───────────────┐            │
   │  │ Private Subnet│───▶ EKS    │
   │  │ (Node Groups) │            │
   │  └───────────────┘            │
   │                               │
   │  NAT Gateway + SGs            │
   └───────────────────────────────┘
```

---

### Prerequisites

- AWS Account with IAM access
- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.5
- AWS CLI configured (`aws configure`)
- kubectl installed for EKS management

---

### Deployment Steps

1. **Clone the repository**

```bash
git clone https://github.com/<your-username>/terraform-aws-eks-platform.git
cd terraform-aws-eks-platform
```

2. **Initialize Terraform**

```bash
terraform init
```

3. **Validate and Plan**

```bash
terraform validate
terraform plan
```

4. **Apply the configuration**

```bash
terraform apply -auto-approve
```

5. **Update kubeconfig to connect with EKS**

```bash
aws eks update-kubeconfig --name <cluster_id> --region <your-region>
```

6. **Verify connection**

```bash
kubectl get nodes
```

---

### Deploy a Sample Application

(Optional, for testing the cluster)

```bash
kubectl create deployment nginx --image=nginx
kubectl expose deployment nginx --port=80 --type=LoadBalancer
kubectl get svc
```

---

### Security Best Practices

- Use private subnets for worker nodes
- Enable IRSA for secure pod IAM access
- Restrict security group ingress to trusted CIDRs
- Rotate IAM roles and access keys

---

### Future Improvements

- Add AutoScaling policies for workloads
- Configure CloudWatch Container Insights
- Integrate with GitHub Actions for CI/CD
- Add Terraform remote backend (S3 + DynamoDB)

---

### License

MIT License. Free to use and modify.

---

### Author

Built with ❤️ using Terraform & AWS by [Digambar Rajaram](https://github.com/digambarrajaram).


