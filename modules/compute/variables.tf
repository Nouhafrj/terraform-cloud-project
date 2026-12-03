variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "app_security_group_id" {
  type = string
}

variable "target_group_arn" {
  type = string
}
variable "iam_instance_profile_name" {
  description = "Name of the IAM instance profile attached to EC2"
  type        = string
}