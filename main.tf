
provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      Owner       = "Cloud-DevOps-Team"
      ManagedBy   = "Terraform"
    }
  }
}
module "network" {
  source = "./modules/network"

  project_name = var.project_name
  environment  = var.environment
  vpc_cidr     = var.vpc_cidr

  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "security" {
  source = "./modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.network.vpc_id
}
module "load_balancer" {
  source = "./modules/load-balancer"

  project_name          = var.project_name
  environment           = var.environment
  vpc_id                = module.network.vpc_id
  public_subnet_ids     = module.network.public_subnet_ids
  alb_security_group_id = module.security.alb_security_group_id
}
module "compute" {
  source = "./modules/compute"

  project_name              = var.project_name
  environment               = var.environment
  private_subnet_ids        = module.network.private_subnet_ids
  app_security_group_id     = module.security.app_security_group_id
  target_group_arn          = module.load_balancer.target_group_arn
  iam_instance_profile_name = module.security.ec2_instance_profile_name
}
module "database" {
  source = "./modules/database"

  project_name         = var.project_name
  environment          = var.environment
  private_subnet_ids   = module.network.private_subnet_ids
  db_security_group_id = module.security.db_security_group_id
  db_password          = var.db_password
}
module "storage" {
  source = "./modules/storage"

  project_name = var.project_name
  environment  = var.environment
}