output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "arn" {
  description = "ARN of the CloudFront function"
  value       = try(aws_cloudfront_function.this[0].arn, null)
}

output "etag" {
  description = "ETag hash of the function"
  value       = try(aws_cloudfront_function.this[0].etag, null)
}

output "live_stage_etag" {
  description = "ETag of the live stage"
  value       = try(aws_cloudfront_function.this[0].live_stage_etag, null)
}
