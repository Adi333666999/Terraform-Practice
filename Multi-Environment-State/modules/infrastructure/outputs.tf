output "config_file_path" {
  value = local_file.name01.filename
}

output "instance_file_paths" {
  value = local_file.name02[*].filename
}