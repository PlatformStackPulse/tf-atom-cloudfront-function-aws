variable "runtime" {
  description = "Runtime for the function (cloudfront-js-1.0 or cloudfront-js-2.0)"
  type        = string
  default     = "cloudfront-js-2.0"
  validation {
    condition     = contains(["cloudfront-js-1.0", "cloudfront-js-2.0"], var.runtime)
    error_message = "runtime must be cloudfront-js-1.0 or cloudfront-js-2.0."
  }
}

variable "code" {
  description = "Source code of the function"
  type        = string
  validation {
    condition     = length(var.code) > 0
    error_message = "code must not be empty."
  }
}

variable "comment" {
  description = "Comment for the function"
  type        = string
  default     = null
}

variable "publish" {
  description = "Whether to publish the function to LIVE stage"
  type        = bool
  default     = true
}
