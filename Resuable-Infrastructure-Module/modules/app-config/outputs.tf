output "config_file_path" {
  description = "Generated configuration file path"
  value       = local_file.config.filename
}
