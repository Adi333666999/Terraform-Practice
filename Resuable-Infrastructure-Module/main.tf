module "app_config" {
  source   = "./modules/app-config"
  for_each = var.environment

  app_name      = var.app_name
  environment   = each.key
  instance_type = each.value.instance_type
  port          = each.value.port
  replicas      = each.value.replicas
  debug_enabled = each.value.debug_enabled
}
