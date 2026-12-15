resource "local_file" "config" {
    filename = "${path.root}/generated/${var.app_name}-${var.environment}.json"
    content = jsonencode({
        app=var.app_name
        environment=var.environment
        instance-type=var.instance_type
        port=var.port
        replicas=var.replicas
        debug_enabled=var.debug_enabled
    })
    lifecycle {
      precondition {
        condition = !(var.environment == "prod" && var.debug_enabled)
        error_message = "Debug mode cannot be enabled in production"
      }
    }
}