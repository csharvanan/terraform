# 1. Creating VPC Main

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "terraform-vpc"
  }
}

#2. Public Subnet

resource "aws_subnet" "public-subnet" {
  vpc_id     = aws_vpc.main.id  # interpolation
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "terraform-public-subnet"
  }
}

# 3. Internet Gateway

resource "aws_internet_gateway" "public-internet-gateway" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "terraform-public-internet-gateway"
  }
}

# 4. Route Table

resource "aws_route_table" "public-route-table" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.public-internet-gateway.id
  }

  tags = {
    Name = "terraform-public-route-table"
  }
}

# 5. Route Table Association

resource "aws_route_table_association" "public-route-table-association" {
  subnet_id      = aws_subnet.public-subnet.id
  route_table_id = aws_route_table.public-route-table.id
}

# 6. Security Group

resource "aws_security_group" "public-security-group" {

  name = "terraform-public-security-group"

  description = "Security-group-for-vpc"

  vpc_id = aws_vpc.main.id          # interpolation

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 7. Terraform EC2 Instance

resource "aws_instance" "public-ec2-instance" {
  ami           = "ami-051e7e5ff9c53105f"
  instance_type = "t3.micro"

  tags = {
    Name = "terraform-public-ec2-instance"
  }
}
