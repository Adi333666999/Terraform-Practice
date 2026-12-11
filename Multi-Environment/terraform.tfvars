app_name = "notes"

environments = {
  "dev" = {
    instance_type = "t3.micro"
    port          = 5000
  }
  "staging" = {
    instance_type = "t3.small"
    port          = 5000
  }
  "prod" = {
    instance_type = "t3.medium"
    port          = 8080
  }
}