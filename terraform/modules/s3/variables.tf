variable "bucket_name" {
  description = "The name of the S3 bucket to create."
  type        = string
}

variable "force_destroy" {
  description = "Allow destroying a non-empty bucket"
  type        = bool
  default     = false
}

variable "versioning_enabled" {
  description = "Bucket versioning status (Enabled, Suspended, Disabled)"
  type        = string
  default     = "Enabled"
}

variable "block_public_acls" {
  description = "Block public ACLs on the S3 bucket"
  type        = bool
  default     = true
}

variable "block_public_policy" {
  description = "Block public bucket policies on the S3 bucket"
  type        = bool
  default     = true
}

variable "ignore_public_acls" {
  description = "Ignore public ACLs on the S3 bucket"
  type        = bool
  default     = true
}

variable "restrict_public_buckets" {
  description = "Restrict public bucket policies on the S3 bucket"
  type        = bool
  default     = true
}

variable "sse_algorithm" {
  description = "Server-side encryption algorithm (AES256 or aws:kms)"
  type        = string
  default     = "AES256"
  validation {
    condition     = contains(["AES256", "aws:kms"], var.sse_algorithm)
    error_message = "SSE algorithm must be AES256 or aws:kms."
  }
}

variable "kms_master_key_id" {
  description = "Optional KMS key ARN/ID when sse_algorithm is aws:kms"
  type        = string
  default     = null
}

variable "objects" {
  type = list(object({
    source = string
    key    = string
  }))
  default = []
}

variable "cors" {
  type = list(object({
    allowed_headers = list(string)
    allowed_methods = list(string)
    allowed_origins = list(string)
    max_age_seconds = number
  }))
  default = []
}

variable "bucket_policy" {
  type    = string
  default = ""
}

variable "bucket_notification" {
  type = object({
    queue = list(object({
      queue_arn = string
      events    = list(string)
    }))
    lambda_function = list(object({
      lambda_function_arn = string
      events              = list(string)
    }))
  })
  default = {
    queue           = []
    lambda_function = []
  }
}
