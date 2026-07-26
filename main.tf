# -----------------------------------------------------------------------------
# tf-atom-cloudfront-function-aws
#
# Single-resource atom: one aws_cloudfront_function, gated by the standard
# `enabled` flag from context.tf. This resource has no tags.
# -----------------------------------------------------------------------------

resource "aws_cloudfront_function" "this" {
  count = local.enabled ? 1 : 0

  name    = coalesce(var.function_name, module.this.id)
  runtime = var.runtime
  code    = var.code
  comment = var.comment
  publish = var.publish
}
