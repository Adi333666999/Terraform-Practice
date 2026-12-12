resource "local_file" "multi_env" {
  for_each = var.environments
  filename = "${local.output_dir}/${each.key}-config.txt"
  content  = <<-EOT
    app=${var.app_name}
    environment=${each.key}
    instance_type=${each.value.instance_type}
    port=${each.value.port}
    replicas=${each.value.replicas}
    debug=${each.key == "dev" ? true : false}
    managed_by=${local.managed_by}
  EOT
}