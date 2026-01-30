# General
variable "aws_region" {}
variable "env" {}
variable "cluster_name" {}

# VPC
variable "vpc_cidr_block" {}
variable "vpc_name" {}
variable "igw_name" {}

# Public Subnets
variable "pub_subnet_count" {
  type = number
}
variable "pub_cidr_block" {
  type = list(string)
}
variable "pub_availability_zone" {
  type = list(string)
}
variable "pub_sub_name" {}

# Private Subnets
variable "pri_subnet_count" {
  type = number
}
variable "pri_cidr_block" {
  type = list(string)
}
variable "pri_availability_zone" {
  type = list(string)
}
variable "pri_sub_name" {}

# Route Tables & NAT
variable "public_rt_name" {}
variable "private_rt_name" {}
variable "eip_name" {}
variable "ngw_name" {}

# Security Group
variable "eks_sg" {}

# EKS Cluster
variable "is_eks_cluster_enabled" {
  type    = bool
  default = false
}
variable "cluster_version" {}
variable "endpoint_private_access" {
  type    = bool
  default = true
}
variable "endpoint_public_access" {
  type    = bool
  default = true
}

# Nodegroups - On-demand
variable "ondemand_instance_types" {
  type    = list(string)
  default = ["t3.medium"]
}
variable "desired_capacity_on_demand" {
  type = number
}
variable "min_capacity_on_demand" {
  type = number
}
variable "max_capacity_on_demand" {
  type = number
}

# Nodegroups - Spot
variable "spot_instance_types" {
  type = list(string)
}
variable "desired_capacity_spot" {
  type = number
}
variable "min_capacity_spot" {
  type = number
}
variable "max_capacity_spot" {
  type = number
}

# Addons
variable "addons" {
  type = list(object({
    name    = string
    version = string
  }))
}

# IAM Roles
variable "is_eks_role_enabled" {
  type    = bool
  default = true
}
variable "is_eks_nodegroup_role_enabled" {
  type    = bool
  default = true
}