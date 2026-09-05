variable "common_tags" {
    default = {
        Project = "roboshop"
        Terraform = "true"
        Environment = "dev"
    }
}

variable "ec2_tags" {
    default = {
        Name = "funcation-demo"
        Environment = "prod"
    }
}

  variable "sg_tags" {
    default = {
    Name = "allow_all_terraform"
  }
}