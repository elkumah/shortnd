

resource "aws_eks_node_group" "shortnd_medium" {
  cluster_name    = aws_eks_cluster.shortnd.name
  node_group_name = "shortnd-eks-node-medium"
  node_role_arn   = aws_iam_role.eks_node.arn
  subnet_ids      = data.terraform_remote_state.networking.outputs.private_subnet_ids

  scaling_config {
    desired_size = 2
    max_size     = 2
    min_size     = 2
  }

  update_config {
    max_unavailable = 1
  }

  instance_types = ["t3.medium"]

  tags = {
    Name        = "shortnd-eks-node-medium"
    Environment = "dev"
    Project     = "shortnd"
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_node_worker,
    aws_iam_role_policy_attachment.eks_node_cni,
    aws_iam_role_policy_attachment.eks_node_ecr,
    aws_eks_addon.vpc_cni
  ]
}