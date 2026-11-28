variable "bucket_name" {
  description = "Unique S3 bucket name"
  type        = string
}

variable "tags" {
  description = "Tags for the bucket"
  type        = map(string)
  default     = {}
}