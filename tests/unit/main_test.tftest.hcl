mock_provider "aws" {}

# Standard tf-label inputs shared by every run block below.
variables {
  namespace = "eg"
  stage     = "test"
  name      = "thing"
  code      = "function handler(event) { return event.request; }"
}

run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should report enabled = true when enabled is left at its default."
  }

  assert {
    condition     = length(aws_cloudfront_function.this) == 1
    error_message = "Exactly one aws_cloudfront_function should be planned when enabled."
  }

  assert {
    condition     = aws_cloudfront_function.this[0].name == "eg-test-thing"
    error_message = "Function name should default to the tf-label id."
  }

  assert {
    condition     = aws_cloudfront_function.this[0].runtime == "cloudfront-js-2.0"
    error_message = "runtime should default to cloudfront-js-2.0."
  }
}

run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "Module should report enabled = false when enabled = false is passed."
  }

  assert {
    condition     = length(aws_cloudfront_function.this) == 0
    error_message = "No aws_cloudfront_function should be planned when disabled."
  }

  assert {
    condition     = output.id == null && output.arn == null
    error_message = "id and arn outputs should be null when the module is disabled."
  }
}
