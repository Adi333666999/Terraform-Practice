app_name = "notes"

api_token = "dummy-dev-token"



environments = {
  "dev" = {
    instance_type = "t3.micro"
    port          = 5000
    replicas      = 1
  }

  "staging" = {
    instance_type = "t3.small"
    port          = 5000
    replicas      = 2
  }

  "prod" = {
    instance_type = "t3.medium"
    port          = 8080
    replicas      = 3
  }
}