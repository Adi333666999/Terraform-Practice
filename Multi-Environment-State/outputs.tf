output "workspace" {
  description = "Active Terraform workspace"
  value       = terraform.workspace
}

output "config_file_path" {
  description = "Path to the generated environment configuration file"
  value       = module.infrastructure.config_file_path
}

output "instance_file_paths" {
  description = "Paths to all generated instance configuration files"
  value       = module.infrastructure.instance_file_paths
}
