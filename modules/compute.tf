# Define the EC2 Instance
resource "aws_instance" "first-terra-ec2" {
  ami           = var.ami_ubu # Pointing to ubuntu image
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.subnet_192_168_100.id

  tags = {
    Name = "first-terra-ec2"
  }
}

# Define the VPC with 192.168.0.0 pool
resource "aws_vpc" "vpc_single_subnet" {
  cidr_block = "192.168.0.0/16" # Example CIDR block

  tags = {
    Name = "single-subnet-vpc"
  }
}

# Define the Subnet
resource "aws_subnet" "subnet_192_168_100" {
  vpc_id     = aws_vpc.vpc_single_subnet.id
  cidr_block = "192.168.100.0/24"

  tags = {
    Name = "subnet_192_168_100"
  }
}
