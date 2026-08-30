variable "env" {
    default = "dev"
}


variable "ami_id" {
    type = string
    default = "ami-0220d79f3f480ecf5"
    description = "RHEL_9"

}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "ec2_tags" {
    type = map
    default = {
        Name = "variable-demo"
        Project = "roboshop"
        Terraform = "true"
        Environment = "dev"
    }
}

variable "sg_name" {
    default = "allow-all-terraform"
    type = string
}
variable "sg_description" {
    type = string 
    default =  "Allow TLS inbound traffic and all outbound traffic"
  
}

variable "sg_from_port" {
    type = number
    default = 0
}

variable "sg_to_port" {
    type = number
    default = 0
}

variable "sg_protocol" {
    type = number
    default = "-1"
}

variable "sg_cidr_blocks" {
    type = list(string)
    default = ["0.0.0.0/0"]
}
    
variable "sg_ipv6_cidr_blocks" {
    type = list
 default = ["::/0"]
}

variable "sg_tags" {
    type = map
    default = {
        Name = "allow_all_terraform"  
    }
}