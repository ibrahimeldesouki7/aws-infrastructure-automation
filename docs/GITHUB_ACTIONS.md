# GitHub Actions configuration

Workflow: [terraform.yml](../.github/workflows/terraform.yml)

## Required configuration

Repository secret:
- `AWS_ROLE_ARN`: IAM role assumed through GitHub OIDC.

Repository variable:
- `AWS_REGION`: AWS provider region.

Create a GitHub Environment named `infrastructure` and configure required reviewers before using the manual `apply` or `destroy` operations. The workflow runs format, init, validate, tfsec, and plan on pushes and pull requests to `master`. Apply and destroy are available only through workflow_dispatch.

The Terraform S3 backend must already exist and the assumed role must have the minimum state-bucket and infrastructure permissions required. The AWS provider now uses the standard credential chain, allowing OIDC credentials rather than provider-level static access keys.
