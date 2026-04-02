variable "allowed_ssh_cidr" {
  description = "CIDR block permitido para SSH (tu IP)"
  type        = string
  sensitive   = true
}

variable "key_name" {
  description = "Nombre de la key pair en AWS para SSH"
  type        = string
  sensitive   = true
}
