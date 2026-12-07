resource "aws_vpc_security_group_ingress_rule" "alb_to_eks_api" {
  security_group_id            = aws_eks_cluster.shortnd.vpc_config[0].cluster_security_group_id
  referenced_security_group_id = "sg-0f9b2c096a7bebb1f"

  description = "Allow ALB traffic to reach Shortnd API pods"
  from_port   = 8000
  to_port     = 8000
  ip_protocol = "tcp"
}