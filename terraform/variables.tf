variable "region" {
  type = string
}

variable "public_subnets" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "azs" {
  type = list(string)
}

variable "private_key_path" {
  description = "Path to SSH private key for EC2 verification (leave empty to skip SSH check)"
  type        = string
  default     = ""
}

variable "datasync_auto_start" {
  description = "Whether to automatically trigger DataSync task execution on apply"
  type        = bool
  default     = true
}

variable "datasync_wait_seconds" {
  description = "Seconds to wait for EC2 user_data to finish mounting EFS before triggering DataSync execution"
  type        = number
  default     = 180
}

variable "use_custom_ami" {
  description = "Use pre-baked custom AMI (ami_name) so NAT Gateway is not needed; set false to use stock Ubuntu 22.04"
  type        = bool
  default     = true
}

variable "ami_name" {
  description = "Name or wildcard pattern of the custom AMI to use for the EC2 mount instance"
  type        = string
  default     = "datasync-ami*"
}

variable "key_name" {
  description = "Optional EC2 SSH key pair name (leave null when not using SSH)"
  type        = string
  default     = null
}

variable "enable_nat_gateway" {
  description = "Enable NAT Gateway for outbound internet from private subnets (needed only when use_custom_ami is false)"
  type        = bool
  default     = false
}

variable "enable_ssm_endpoints" {
  description = "Create SSM VPC Interface Endpoints (ssm, ssmmessages, ec2messages) for private Session Manager without a NAT Gateway"
  type        = bool
  default     = false
}

variable "bucket_force_destroy" {
  description = "Allow destroying a non-empty destination S3 bucket (keep false in production)"
  type        = bool
  default     = false
}

variable "enforce_efs_tls_policy" {
  description = "Enforce TLS in-transit on EFS via file system policy (requires amazon-efs-utils / mount.efs on clients)"
  type        = bool
  default     = false
}

