provider "aws" {
  region = var.region
  
}

resource "aws_instance" "ec2" {
  ami           = var.ami
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.sg1.id]
  user_data     = <<EOF
    #!/bin/bash
    yum update -y
    yum install -y python3
    python3 --version
    EOF
  tags = {
     Name = "Terraform_instance"
  }
}

resource "aws_s3_bucket" "myBucket2" {
  bucket = var.aws_s3_bucket
}


resource "aws_security_group" "sg1" {
  name        = "sg1"
  description = "Dev_Env_Security"

  ingress  {
    description = "ssh"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress    {
    description = "https request"
    from_port = 443
    to_port = 443 
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "HTTP request"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_ebs_volume" "vol1" {
    size = var.aws_ebs_volume 
    availability_zone = "us-east-1a"
   
    tags ={
        
       name ="This is block storage"
    }


}

resource "aws_ebs_snapshot" "snapshot1" {
    volume_id = aws_ebs_volume.vol1.id

    tags = {
        name="Helloworld snapshot"
    }

  
}