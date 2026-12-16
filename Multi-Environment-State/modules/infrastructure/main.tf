resource "local_file" "name01" {
  filename = "${var.output_dir}/environment.json"
  content = jsonencode({
    app_name    = var.app_name
    environment = var.environment
    monitoring  = var.monitoring
    backup      = var.backup
  })
}

resource "local_file" "name02" {
  filename   = "${var.output_dir}/instance-${count.index + 1}.txt"
  count      = var.instance_count
  content    = <<-EOF
        type = ${var.instance_type}
        monitoring = ${var.monitoring}
        backup = ${var.backup}
        EOF
  depends_on = [local_file.name01]
  lifecycle { create_before_destroy = true }
}

