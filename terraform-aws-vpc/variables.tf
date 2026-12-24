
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
    default = {}
}

