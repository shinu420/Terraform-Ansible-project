data "aws_ami" "amazon_linux" {

  most_recent = true
  owners = ["amazon"]

  filter {

    name = "name"
    values = ["al2023-ami-*-x86_64"]

  }

}

resource "aws_instance" "app" {

  count = 2

  ami = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

  subnet_id = var.subnet_id
  vpc_security_group_ids = [var.sg_id]

  associate_public_ip_address = true
  key_name = "devops-key"

  tags = {
    Name = "app-server-${count.index}"
  }

}