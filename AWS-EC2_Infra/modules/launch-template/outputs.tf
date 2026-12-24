output "launch_template_id" {
  description = "ID of the EC2 Launch Template"
  value       = aws_launch_template.ec2.id
}

output "latest_version" {
  description = "Latest version of the EC2 Launch Template"
  value       = aws_launch_template.ec2.latest_version
}
