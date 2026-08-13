variable "name_prefix" {
  description = "Your name prefix to label all resources"
  type        = string
  default     = "alexs3"
}

variable "aws_region" {
  description = "AWS region to create resources in"
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS CLI profile to use for Terraform configuration"
  type        = string
  default     = "alexongmac"
}

variable "bucket_name" {
    description = "the bucket name"
    type = string
    default = 
}