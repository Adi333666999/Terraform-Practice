module "infrastructure" {
  source = "./modules/infrastructure"

  app_name       = var.app_name
  environment    = var.environment
  instance_count = var.instance_count
  instance_type  = var.instance_type
  monitoring     = var.monitoring
  backup         = var.backup
  output_dir     = local.output_dir

}