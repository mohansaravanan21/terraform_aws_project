
resource "aws_instance" "web1" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public_subnets[0].id
  security_groups             = [aws_security_group.sg.id]
  user_data                   = base64encode(file("userdata1.sh"))
  associate_public_ip_address = true

  tags = {
    Name = "web-server-1"
  }
}

resource "aws_instance" "web2" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public_subnets[1].id
  security_groups             = [aws_security_group.sg.id]
  user_data                   = base64encode(file("userdata2.sh"))
  associate_public_ip_address = true

  tags = {
    Name = "web-server-2"
  }
}
