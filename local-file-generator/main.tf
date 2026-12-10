resource "local_file" "app_config" {
  filename = "${path.module}/${var.env}-config.txt"
  content  = "${var.env} & ${var.application_name}"
}