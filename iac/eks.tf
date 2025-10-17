
data "aws_caller_identity" "current" {}


module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~>20.37.2"

  cluster_name    = var.project_name
  cluster_version = var.eks_cluster_version

  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

  cluster_endpoint_public_access = true

  access_entries = {
    TerraformExecutionUser = {
      principal_arn = data.aws_caller_identity.current.arn

      policy_associations = {
        EKSAdmin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
          access_scope = {
            type = "cluster"
          }
        }
      }
    }
  }

  eks_managed_node_groups = {
    general_purpose = {
      name           = "${var.project_name}-node-group"
      instance_types = var.eks_node_instance_types

      min_size     = var.eks_node_min_size
      max_size     = var.eks_node_max_size
      desired_size = var.eks_node_desired_size

      subnet_ids = module.vpc.private_subnets
    }
  }

  tags = {
    "Project"     = var.project_name
    "ManagedBy"   = "Terraform"
    "Environment" = "Development"
  }
}
