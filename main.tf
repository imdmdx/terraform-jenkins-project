resource "aws_instance" "jenkins_server" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name        = "Jenkins-Terraform-EC2"
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }
}
