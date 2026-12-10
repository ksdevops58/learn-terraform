variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "instance type of ec2"

    validation {
        condition = contains (["t3.micro","t3.small","t3.medium","t3.large"],var.instance_type)
        error_message = "Instance type should be in one among t3.micro,t3.small,t3.medium,t3.large"
    }
}

variable "ami_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
    description = "ami-id for the instance"


}

variable "environment"{
    default = "dev"
}

variable "project" {
    default = "roboshop"
}

variable "instances" {
    type = list
    default = ["mongodb","rabbitmq","redis","mysql","catalogue","user","cart","shipping","payment","frontend"]
}


variable "zone_id" {
    default = "Z08201822DLYEN8YY7HD"
}

variable "domain_name" {
    default = "sdaws.store1"  
}