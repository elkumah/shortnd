# Allow GitHub Actions to retrieve EKS cluster connection details.
resource "aws_iam_role_policy" "github_actions_eks" {
  name = "shortnd-github-actions-eks"
  role = aws_iam_role.github_actions.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid      = "DescribeShortndEKSCluster"
        Effect   = "Allow"
        Action   = ["eks:DescribeCluster"]
        Resource = aws_eks_cluster.shortnd.arn
      }
    ]
  })
}

# Register GitHub Actions as an authenticated EKS principal.
resource "aws_eks_access_entry" "github_actions" {
  cluster_name      = aws_eks_cluster.shortnd.name
  principal_arn     = aws_iam_role.github_actions.arn
  type              = "STANDARD"
  kubernetes_groups = ["shortnd-deployer"]
}