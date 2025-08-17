output "cluster_id" {
  description = "EKS cluster ID."
  value       = module.eks.cluster_id
}

output "cluster_endpoint" {
  description = "Endpoint for EKS control plane."
  value       = module.eks.cluster_endpoint
}

output "cluster_security_group_id" {
  description = "Security group ids attached to the cluster control plane."
  value       = module.eks.cluster_security_group_id
}


output "oidc_provider_arn" {
  value = module.eks.oidc_provider_arn
}

#output "zz_update_kubeconfig_command" {
  # value = "aws eks update-kubeconfig --name " + module.eks.cluster_id
#  value = format("%s %s %s %s", "aws eks update-kubeconfig --name", module.eks.cluster_id, "--region", var.aws_region)
#}

output "node_group_role_name" {
  description = "IAM role name for the default EKS managed node group."
  value       = module.eks.eks_managed_node_groups["default"].iam_role_name
}

output "node_group_role_arn" {
  description = "IAM role ARN for the default EKS managed node group."
  value       = module.eks.eks_managed_node_groups["default"].iam_role_arn
}