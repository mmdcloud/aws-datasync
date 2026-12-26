variable "name" {}
variable "ami_id" {}
variable "instance_type" {}
variable "key_name" {
  description = "Optional EC2 SSH key pair name"
  type        = string
  default     = null
}
variable "associate_public_ip_address" {}
variable "user_data" {}
variable "subnet_id" {}
variable "security_groups" {}
variable "instance_profile" {}

variable "http_tokens" {
  description = "Whether IMDSv2 session tokens are required (required or optional)"
  type        = string
  default     = "required"
}

variable "http_put_response_hop_limit" {
  description = "PUT response hop limit for instance metadata requests"
  type        = number
  default     = 1
}

variable "root_volume_encrypted" {
  description = "Whether to encrypt the root EBS volume"
  type        = bool
  default     = true
}

variable "root_volume_type" {
  description = "EBS volume type for the root block device"
  type        = string
  default     = "gp3"
}
