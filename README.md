The versions used in the project
providers

hashicorp/aws = 5.3

modules

terraform-aws-modules/ec2-instance/aws = 5.2.1
terraform-aws-modules/vpc/aws = 5.1.0


Following resources are created with this TF script

role "app-server-role" with policies:

AmazonSSMManagedInstanceCore
AmazonEC2ContainerRegistryFullAccess


role "gitlab-runner-role" with policies:

AmazonSSMFullAccess
AmazonEC2ContainerRegistryFullAccess


vpc "main"
security group "main"
security group "app-server"
ec2 server "ec2_app_server" with:

Role: app-server-role
Security Group: app-server


ec2 server "ec2_gitlab_runner"

Role: gitlab-runner-role
Security Group: main



NOTE: both servers are using the Ubuntu image: ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-*

For local Terraform runs, authenticate with the AWS CLI credential chain (for example, an AWS IAM Identity Center profile) and set the non-secret Terraform input variables in a local tfvars file. Do not store AWS access keys in Terraform configuration or commit tfvars files.

GitHub Actions uses GitHub OIDC to assume an IAM role; configure the repository secret `AWS_ROLE_ARN` and variable `AWS_REGION`. See [GitHub Actions configuration](docs/GITHUB_ACTIONS.md).

Notes:

For verbose output, set export TF_LOG=DEBUG before running TF commands
When using the S3 backend for local runs, authenticate through the AWS CLI credential chain before running terraform init and terraform plan. In GitHub Actions, the workflow obtains temporary credentials through GitHub OIDC.