variable "project_name" {
  description = "The name of the project, used for tagging resources"
  type        = string
  default     = "hsc"
}

variable "aws_region" {
  description = "The AWS region where resources will be created"
  type        = string
  default     = "eu-west-1"
}

variable "availability_zones" {
  description = "A list of availability zones to deploy resources into"
  type        = list(string)
  default     = ["eu-west-1a", "eu-west-1b", "eu-west-1c"]
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "private_subnets" {
  description = "A list of CIDR blocks for the private subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "public_subnets" {
  description = "A list of CIDR blocks for the public subnets"
  type        = list(string)
  default     = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]
}

variable "eks_cluster_version" {
  description = "The desired kubernetes version for the EKS cluster"
  type        = string
  default     = "1.34"
}

variable "eks_node_instance_types" {
  description = "A list of the EC2 instances types used in the EKS"
  type        = set(string)
  default     = ["t3.medium", "t3.micro"]
}

variable "eks_node_min_size" {
  description = "minimum worker node"
  type        = number
  default     = 1
}

variable "eks_node_max_size" {
  description = "maximum worker node"
  type        = number
  default     = 3
}

variable "eks_node_desired_size" {
  description = "desired worker node"
  type        = number
  default     = 2
}
