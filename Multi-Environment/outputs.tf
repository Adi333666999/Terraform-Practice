output "config_files" {
  description = "Generated config file path per environment"
  value = {
    for env, file in local_file.multi_env : env => file.filename
  }
}
