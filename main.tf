# Configure AWS Provider
provider "aws" {
  region = "ap-southeast-2" # You can change it to your preferred region
}

resource "aws_instance" "codeflycs" {
  ami                    = "ami-09a2f74ce8538e414"
  instance_type          = "t3.micro" #m7i-flex.large # You can change it as per your need
  count                  = 1
  key_name               = "windows-demo.pem" # change if key name is different in aws account
  subnet_id              = "subnet-0f34981061461e4b1" # Change it with your subnet id
  vpc_security_group_ids = ["sg-061a6ce79c212cc35"] # Change it with your security group
  tags = {
    Name = "codeflycs-ec2"
  }
}

output "ec2_public_ips" {
  value = aws_instance.codeflycs[*].public_ip
}

