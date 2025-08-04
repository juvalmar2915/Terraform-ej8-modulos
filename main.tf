provider "aws" {
  region = var.aws_region
}

module "network" {
  source = "./modules/network"

  aws_region  = var.aws_region
}

module "instance" {
  source = "./modules/instance"

  vpc_id           = module.network.vpc_id
  public_subnet_id = module.network.public_subnet_a_id
}
