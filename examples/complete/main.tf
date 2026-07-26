# -----------------------------------------------------------------------------
# Complete example: tf-atom-cloudfront-function-aws
# -----------------------------------------------------------------------------

provider "aws" {
  region = "us-east-1"
}

module "cloudfront_function" {
  source = "../../"

  namespace   = "eg"
  environment = "use1"
  stage       = "app"
  name        = "rewrite"

  runtime = "cloudfront-js-2.0"
  comment = "Rewrite directory index requests to index.html"
  publish = true

  code = <<-EOT
    function handler(event) {
      var request = event.request;
      if (request.uri.endsWith('/')) {
        request.uri += 'index.html';
      }
      return request;
    }
  EOT
}

output "function_arn" {
  description = "ARN of the CloudFront function."
  value       = module.cloudfront_function.arn
}
