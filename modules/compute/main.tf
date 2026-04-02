resource "aws_instance" "bastion" {
  ami           = "ami-01b14b7ad41e17ba4" # Amazon Linux (puedes ajustar por región)
  instance_type = "t2.micro"

  subnet_id = var.public_subnet_id

  vpc_security_group_ids = [var.bastion_sg_id]

  key_name = var.key_name

  associate_public_ip_address = true

  tags = {
    Name = "bastion-host"
  }
}


resource "aws_instance" "backend" {
  ami           = "ami-01b14b7ad41e17ba4"
  instance_type = "t2.micro"

  subnet_id = var.private_subnet_id

  vpc_security_group_ids = [var.backend_sg_id]

  key_name = var.key_name

  tags = {
    Name = "backend-server"
  }
}