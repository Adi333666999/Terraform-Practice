locals {
  output_dir = "generated"
  managed_by = "terraform"
}

resource "local_file" "multi_env" {
  for_each = var.environments
  filename = "${local.output_dir}/${each.key}-config.txt"
  content  = <<-EOT
    app=${var.app_name}
    environment=${each.key}
    instance_type=${each.value.instance_type}
    port=${each.value.port}
    managed_by=${local.managed_by}
  EOT
}
