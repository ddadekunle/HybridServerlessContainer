output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr_block" {
  value       = module.vpc.vpc_cidr_block
  description = "The CIDR block of the vpc"
}

output "public_subnet_ids" {
  description = "A list of public subnet ids"
  value       = module.vpc.public_subnets
}

output "private_subnet_ids" {
  description = "A list of private subnet ids"
  value       = module.vpc.private_subnets
}

output "nat_gateway_public_ips" {
  description = "A list of NAT gateway public IPs"
  value       = module.vpc.nat_public_ips
}

output "eks_cluster_name" {
  description = "the name of the cluster"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "the endpoint of the EKS kubernetes API server"
  value       = module.eks.cluster_endpoint
}

output "eks_cluster_oidc_provider_arn" {
  description = "the ARN of the OIDC provider for the EKS cluster"
  value       = module.eks.oidc_provider_arn
}

output "configure_kubectl" {
  description = "the command to configure kubectl to connect to the EKS cluster"
  value       = "aws eks --region ${var.aws_region} update-kubeconfig --name ${module.eks.cluster_name}"
}
