output "config_files" {
  description = "Generated configuration file paths per environment"
  value = {
    for env, mod in module.app_config : env => mod.config_file_path
  }
}
