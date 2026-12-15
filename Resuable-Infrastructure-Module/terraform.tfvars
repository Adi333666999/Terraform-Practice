app_name = "note"

environment = {
  "dev" = {
    instance_type = "t3.micro"
    port          = 5000
    replicas      = 1
    debug_enabled = true
  }

  "staging" = {
    instance_type = "t3.small"
    port          = 5000
    replicas      = 2
    debug_enabled = false
  }

  "prod" = {
    instance_type = "t3.medium"
    port          = 8080
    replicas      = 3
    debug_enabled = false
  }
}