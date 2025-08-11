resource "aws_instance" "bastion" {
  ami                         = "ami-0059e0da390478151"
  instance_type               = "t2.micro"
  key_name                    = "hanu"
  subnet_id                   = aws_subnet.public_subnet.id
  vpc_security_group_ids      = [aws_security_group.bastion_sg.id]
  associate_public_ip_address = true

  tags = {
    Name = "Bastion-Host"
  }
}

resource "aws_instance" "frontend" {
  ami                    = "ami-0059e0da390478151"
  instance_type          = "t2.micro"
  key_name               = "hanu"
  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.frontend_sg.id]

  tags = {
    Name = "Frontend-Server"
  }
}

resource "aws_instance" "backend" {
  ami                    = "ami-0059e0da390478151"
  instance_type          = "t2.micro"
  key_name               = "hanu"
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.backend_sg.id]

  tags = {
    Name = "Backend-Server"
  }
}

resource "aws_instance" "database" {
  ami                    = "ami-0059e0da390478151"
  instance_type          = "t2.micro"
  key_name               = "hanu"
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  tags = {
    Name = "Database-Server"
  }
}
