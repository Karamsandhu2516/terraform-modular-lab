provider "aws" {
  region = "us-east-1"
}

# Find the latest Amazon Linux AMI
data "aws_ami" "latest_al2023" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

# Find your default VPC and Subnet automatically
data "aws_vpc" "default" { default = true }

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# THE MODULE CALL: This links the root to the lego brick
module "my_web_app" {
  source      = "./modules/web_server" # This tells Terraform where the brick is
  ami_id      = data.aws_ami.latest_al2023.id
  subnet_id   = data.aws_subnets.default.ids[0]
  server_name = "Karam-Modular-Server"
}

output "web_server_ip" {
  value = module.my_web_app.server_ip 
}