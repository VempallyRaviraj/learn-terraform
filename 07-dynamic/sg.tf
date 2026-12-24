resource "aws_security_group" "dynamic-demo" {
  name        = "dynamic-demo"
  description = "Allow HTTP and HTTPS inbound traffic"


  dynamic "ingress" { # terraform will give us block name as special variables
    for_each = var.ingress_rules
    content {
        from_port   = ingress.value.port
        to_port     = ingress.value.port
        protocol    = "tcp"
        cidr_blocks = ingress.value.cidr_blocks
    }
  } 

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "dynamic-demo"
  }
}