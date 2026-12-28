variable "aws_region" {
  description = "Region for the whole store."
  type        = string
  default     = "us-east-1"
}

variable "state_bucket" {
  description = "Terraform state bucket from the aws-foundation stack, used to read the other stacks' outputs."
  type        = string
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version. Keep it in standard support ($0.10 an hour); extended support costs $0.60. 1.36 is in standard support until August 2, 2027."
  type        = string
  default     = "1.36"
}

variable "node_instance_types" {
  description = "Graviton instance types for the node group. t4g.small is on the EC2 free tier eligible list; t4g.medium isn't. With SPOT, list more than one to give Spot more pools to draw from."
  type        = list(string)
  default     = ["t4g.small"]
}

variable "node_capacity_type" {
  description = "ON_DEMAND, or SPOT for spare capacity at up to about 70% off that AWS can reclaim with 2 minutes' notice."
  type        = string
  default     = "ON_DEMAND"

  validation {
    condition     = contains(["ON_DEMAND", "SPOT"], var.node_capacity_type)
    error_message = "node_capacity_type must be ON_DEMAND or SPOT."
  }
}

variable "cluster_admin_arns" {
  description = "IAM users or roles (keyed by a label) that get cluster admin, besides the GitHub deploy role. Include whoever runs terraform locally, or Helm can't install the controller."
  type        = map(string)
  default     = {}
}

variable "api_public_access_cidrs" {
  description = "CIDRs allowed to reach the public Kubernetes API endpoint. IAM still decides who gets in."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "lb_controller_chart_version" {
  description = "Helm chart version of the AWS Load Balancer Controller (chart 1.14.x ships controller v2.14.x)."
  type        = string
  default     = "1.14.0"
}
