# Unit Tests for tf-atom-cloudfront-function-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Run with:         terraform test -test-directory=tests/unit
# Run verbose:      terraform test -test-directory=tests/unit -verbose
# Run specific run: terraform test -test-directory=tests/unit -run "creates_when_enabled"

mock_provider "aws" {}

# Standard tf-label inputs shared by every run. Module-specific required
# inputs (none currently — this atom exposes only the tf-label context) are
# added here with valid sample values when the atom gains resources.
variables {
  namespace = "eg"
  stage     = "test"
  name      = "thing"
}

# ---------------------------------------------------------------------------
# Test: module is enabled by default and reports enabled=true
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should report enabled=true when the enabled input defaults to true."
  }
}

# ---------------------------------------------------------------------------
# Test: setting enabled=false disables the module (creates nothing)
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "Module should report enabled=false when enabled input is set to false."
  }
}
