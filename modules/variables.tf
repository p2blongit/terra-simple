# S3 Variables

#variable "bucket_name" {
#  description = "prefix of s3 bucket for app data"
#  type        = string
#}

# EC2 Variables
variable "ami_ubu" {
  description = "Amazon machine image to use for ec2 instance"
  type        = string
  default     = "ami-011899242bb902164" # Ubuntu 20.04 LTS // us-east-1
}