module "network" {
  source = "../../modules/network"

  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr

  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "builder" {
  count = var.enable_builder ? 1 : 0

  source = "../../modules/builder"

  project_name     = var.project_name
  vpc_id           = module.network.vpc_id
  public_subnet_id = module.network.public_subnet_ids[0]

  allowed_ssh_cidr = var.allowed_ssh_cidr
  instance_type    = var.builder_instance_type
}