variable "name" {
    type = string
    default = "locals"
}

variable "environment" {
    type = string
    default = "dev"
}
/* 
variable "instance_name" {
    type = string 
    default = "${var.name}-${var.environment}" #local-environment
} */ # this is invalid variable with varaible should not you used


/* variable "common_tags" {
    default = {
        Project = "roboshop"
        Terraform = "true"
        Environment = "dev"
    }
} */

variable "ec2_tags" {
    default = {
        Name = "locals-demo"
        Environment = "prod"
    }
}

  variable "sg_tags" {
    default = {
    Name = "allow_all_terraform"
  }
}