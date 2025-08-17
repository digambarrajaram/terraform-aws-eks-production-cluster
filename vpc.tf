
resource "random_integer" "cluster-number" {
  max = 100
  min = 1
}

locals {
  cluster_name = "VPC-EKS-${random_integer.cluster-number.result}"
}

module "vpc" {
  source = "terraform-aws-modules/vpc/aws"
  version = "5.8.1"

  name = "Terraform-VPC-EKS"
  cidr = "10.0.0.0/16"

  azs             = ["ap-south-1a", "ap-south-1b"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets  = ["10.0.101.0/24", "10.0.102.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true

  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Terraform   = "true"
    Environment = "dev"
    Project     = "eks-vpc"
  }

  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"   # Required for EKS public load balancers
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"  # Required for EKS internal load balancers
  }
}


