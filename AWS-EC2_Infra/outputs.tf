output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "asg_name" {
  value = module.autoscaling.asg_name

}

output "asg_arn" {
  value = module.autoscaling.asg_arn

}