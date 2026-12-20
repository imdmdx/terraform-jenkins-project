terraform {
  backend "s3" {
    bucket       = "terra123321"
    key          = "jenkins/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
