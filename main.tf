data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}


resource "aws_instance" "AWS-lab" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type 
  associate_public_ip_address = true

  user_data = <<-EOF
    #!/bin/bash
    echo "AWS class lab EC2 is ready" > /etc/motd
  EOF

  tags = {
    Name = var.instance_name
  }
}
