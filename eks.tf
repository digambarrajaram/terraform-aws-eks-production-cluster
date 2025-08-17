module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.8.5" # latest stable version


  cluster_name    = local.cluster_name
  cluster_version = "1.30"
  cluster_endpoint_public_access = true

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  enable_irsa = true

  #manage_aws_auth_configmap = true

  eks_managed_node_group_defaults = {
    ami_type               = "AL2_x86_64"
    instance_types         = ["t3.medium"]
    vpc_security_group_ids = [aws_security_group.eks-vpc-sg.id]
  }
  eks_managed_node_groups = {
    default = {
      desired_size = 2
      min_size     = 1
      max_size     = 3
      # Add SSH key if you want login access
      key_name = "manage-node-1"
    }
  }

  tags = {
    Terraform   = "true"
    Environment = "dev"
    Project     = "eks"
  }
}