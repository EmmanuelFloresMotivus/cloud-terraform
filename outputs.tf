output "bastion_public_ip" {
  value = module.compute.bastion_public_ip
}

output "backend_private_ip" {
  value = module.compute.backend_private_ip
}