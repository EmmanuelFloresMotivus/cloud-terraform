variable "vpc_id" {
  description = "VPC ID donde se crearán los security groups"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR block permitido para SSH (tu IP)"
  type        = string
  sensitive   = true
}