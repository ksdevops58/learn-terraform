
# optional

variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
}

# mandatory
 variable "project" {
    type = string
 }

 # mandatory 

 variable "environment" {
    type = string
 }

variable "vpc_tags" {
    type = map
    default = { }
}

variable "ig_tags" {
    type = map
    default = {}
}


variable "public_subnet_cidrs" {
    type = list
    default = ["10.0.1.0/24","10.0.2.0/24"]
}

variable "public_tags" {
    default = {}
}

