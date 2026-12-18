module "vpc" {
  source = "./modules/vpc"

  project_name    = local.name_prefix
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

module "security_group" {
  source = "./modules/security-group"

  project_name  = local.name_prefix
  vpc_id        = module.vpc.vpc_id
  ingress_rules = var.ingress_rules
}
