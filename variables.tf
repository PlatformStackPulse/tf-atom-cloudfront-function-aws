# -----------------------------------------------------------------------------
# Module-Specific Variables
#
# Note: Standard labeling variables (enabled, namespace, tenant, environment,
# stage, name, delimiter, attributes, tags, label_order, etc.) are provided
# by context.tf via the tf-label module.
# -----------------------------------------------------------------------------

variable "function_name" {
  description = "Name of the CloudFront function. Defaults to the tf-label id (module.this.id) when null."
  type        = string
  default     = null
}

variable "runtime" {
  description = "Identifier of the function's runtime: cloudfront-js-1.0 or cloudfront-js-2.0."
  type        = string
  default     = "cloudfront-js-2.0"

  validation {
    condition     = contains(["cloudfront-js-1.0", "cloudfront-js-2.0"], var.runtime)
    error_message = "runtime must be one of: cloudfront-js-1.0, cloudfront-js-2.0."
  }
}

variable "code" {
  description = "Source code of the CloudFront function."
  type        = string

  validation {
    condition     = length(var.code) > 0
    error_message = "code must be a non-empty string."
  }
}

variable "comment" {
  description = "Comment describing the function."
  type        = string
  default     = null
}

variable "publish" {
  description = "Whether to publish the function to the LIVE stage on creation/update."
  type        = bool
  default     = true
}
