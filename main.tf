resource "aws_cloudfront_function" "this" {
  count = module.this.enabled ? 1 : 0

  name    = module.this.id
  runtime = var.runtime
  code    = var.code
  comment = var.comment
  publish = var.publish
}
