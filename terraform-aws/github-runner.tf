# --------------------------------------------------
# Amazon Linux 2023 AMI
# --------------------------------------------------

data "aws_ami" "github_runner" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# --------------------------------------------------
# IAM Role for EC2 Runner
# --------------------------------------------------

resource "aws_iam_role" "github_runner" {
  name = "shortnd-github-runner-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  tags = {
    Name    = "shortnd-github-runner-role"
    Project = "shortnd"
  }
}

# Allow Systems Manager to manage the EC2 instance

resource "aws_iam_role_policy_attachment" "github_runner_ssm" {
  role       = aws_iam_role.github_runner.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# EC2 instance profile

resource "aws_iam_instance_profile" "github_runner" {
  name = "shortnd-github-runner-profile"
  role = aws_iam_role.github_runner.name
}

# --------------------------------------------------
# Security Group for GitHub Runner
# --------------------------------------------------

resource "aws_security_group" "github_runner" {
  name        = "shortnd-github-runner-sg"
  description = "Security group for Shortnd GitHub Actions runner"
  vpc_id      = data.terraform_remote_state.networking.outputs.vpc_id

  # No inbound rules required.
  # Administration will use AWS Systems Manager.

  tags = {
    Name    = "shortnd-github-runner-sg"
    Project = "shortnd"
  }
}

# Allow outbound HTTPS for GitHub, AWS APIs and SSM

resource "aws_vpc_security_group_egress_rule" "github_runner_https" {
  security_group_id = aws_security_group.github_runner.id

  description = "Allow outbound HTTPS"
  ip_protocol = "tcp"
  from_port   = 443
  to_port     = 443
  cidr_ipv4   = "0.0.0.0/0"
}
resource "aws_vpc_security_group_egress_rule" "github_runner_http" {
  security_group_id = aws_security_group.github_runner.id

  description = "Allow outbound HTTP"
  ip_protocol = "tcp"
  from_port   = 80
  to_port     = 80
  cidr_ipv4   = "0.0.0.0/0"
}
# --------------------------------------------------
# Allow Runner to Reach the Private EKS API
# --------------------------------------------------

resource "aws_vpc_security_group_ingress_rule" "github_runner_to_eks" {
  security_group_id = aws_eks_cluster.shortnd.vpc_config[0].cluster_security_group_id

  referenced_security_group_id = aws_security_group.github_runner.id

  description = "Allow GitHub runner to access private EKS API"
  ip_protocol = "tcp"
  from_port   = 443
  to_port     = 443
}

# --------------------------------------------------
# EC2 GitHub Actions Runner
# --------------------------------------------------

resource "aws_instance" "github_runner" {
  ami                    = "ami-0f89c34c58de6af79"
  instance_type          = "t3.small"
  subnet_id              = data.terraform_remote_state.networking.outputs.private_subnet_ids[0]
  vpc_security_group_ids = [aws_security_group.github_runner.id]

  iam_instance_profile = aws_iam_instance_profile.github_runner.name

  associate_public_ip_address = false

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  tags = {
    Name        = "shortnd-github-runner"
    Environment = "dev"
    Project     = "shortnd"
  }

  depends_on = [
    aws_iam_role_policy_attachment.github_runner_ssm
  ]
}

# --------------------------------------------------
# Outputs
# --------------------------------------------------

output "github_runner_instance_id" {
  description = "EC2 instance ID for the GitHub Actions runner"
  value       = aws_instance.github_runner.id
}

output "github_runner_private_ip" {
  description = "Private IP address of the GitHub Actions runner"
  value       = aws_instance.github_runner.private_ip
}