resource "aws_security_group" "this" {
  name   = local.resource_name
  vpc_id = local.vpc_id
  tags   = merge(local.tags, { Name = local.resource_name })

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_security_group_rule" "this-vpn4-from-world" {
  security_group_id = aws_security_group.this.id
  type              = "ingress"
  protocol          = "udp"
  from_port         = 41641
  to_port           = 41641
  cidr_blocks       = ["0.0.0.0/0"]
}

resource "aws_security_group_rule" "this-vpn6-from-world" {
  security_group_id = aws_security_group.this.id
  type              = "ingress"
  protocol          = "udp"
  from_port         = 41641
  to_port           = 41641
  ipv6_cidr_blocks  = ["::/0"]
}

resource "aws_security_group_rule" "this-4-to-world" {
  security_group_id = aws_security_group.this.id
  type              = "egress"
  protocol          = "-1"
  from_port         = 0
  to_port           = 0
  cidr_blocks       = ["0.0.0.0/0"]
}

resource "aws_security_group_rule" "this-6-to-world" {
  security_group_id = aws_security_group.this.id
  type              = "egress"
  protocol          = "-1"
  from_port         = 0
  to_port           = 0
  ipv6_cidr_blocks  = ["::/0"]
}
