resource "aws_instance" "server" {
  ami           = var.ami_id
  instance_type = "t2.micro"
  subnet_id     = var.subnet_id

  tags = {
    Name = var.server_name
  }
}
