provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "one" {
  count                  = 3
  ami                    = "ami-08f44e8eca9095668"
  instance_type          = "c7i-flex.large"
  key_name               = "netflix-jenkins"
  vpc_security_group_ids = ["sg-0b653afa3f6211d54"]
  tags = {
    Name = var.instance_names[count.index]
  }
}

variable "instance_names" {
  default = ["parent", "dev-1", "test-1"]
}

resource "aws_s3_bucket" "one" {
  bucket = "my-project-bucket-jenkins-ansible-netflix-1234"
}

resource "aws_s3_bucket_versioning" "one" {
  bucket = aws_s3_bucket.one.id

  versioning_configuration {
    status = "Enabled"
  }
}
