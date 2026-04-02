terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.39.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}


module "network" {
  source = "./modules/network"
}

module "security" {
  source = "./modules/security"

  vpc_id               = module.network.vpc_id
  allowed_ssh_cidr     = var.allowed_ssh_cidr
}


module "compute" {
  source = "./modules/compute"

  public_subnet_id  = module.network.public_subnet_id
  private_subnet_id = module.network.private_subnet_id

  bastion_sg_id = module.security.bastion_sg_id
  backend_sg_id = module.security.backend_sg_id

  key_name = var.key_name
}