output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "The id (name) of the CloudFront function."
  value       = try(aws_cloudfront_function.this[0].id, null)
}

output "arn" {
  description = "The ARN of the CloudFront function."
  value       = try(aws_cloudfront_function.this[0].arn, null)
}

output "status" {
  description = "Status of the CloudFront function (UNPUBLISHED, UNASSOCIATED, ASSOCIATED)."
  value       = try(aws_cloudfront_function.this[0].status, null)
}

output "etag" {
  description = "ETag hash of the CloudFront function."
  value       = try(aws_cloudfront_function.this[0].etag, null)
}
