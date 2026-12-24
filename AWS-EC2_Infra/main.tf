module "security_group" {
  source = "./modules/security-group"

  project_name = var.project_name
  vpc_id       = var.vpc_id
  app_port     = var.app_port
}

module "launch_template" {
  source = "./modules/launch-template"

  project_name  = var.project_name
  ami_id        = var.ami_id
  instance_type = var.instance_type
  ec2_sg_id     = module.security_group.ec2_sg_id
  user_data     = base64encode(file("${path.module}/user-data/install-nginx.sh"))

}

module "alb" {
  source = "./modules/alb"

  project_name      = var.project_name
  vpc_id            = var.vpc_id
  public_subnet_ids = var.public_subnet_ids
  alb_sg_id         = module.security_group.alb_sg_id
  app_port          = var.app_port

}

module "autoscaling" {
  source = "./modules/autoscaling"

  project_name            = var.project_name
  private_subnet_ids      = var.private_subnet_ids
  launch_template_id      = module.launch_template.launch_template_id
  launch_template_version = module.launch_template.latest_version
  target_group_arn        = module.alb.target_group_arn
  min_size                = var.min_size
  desired_capacity        = var.desired_capacity
  max_size                = var.max_size

}