variable "instances" {
    type = map
    default = {
        mongodb = {
            instance_type = "t3.micro"
            port_no = 27017

        },
        redis = {
            instance_type = "t3.micro"
            port_no = 6379
        },

        mysql = {
            instance_type = "t3.micro"
            port_no = 3306
        },
        rabbitmq = {
            instance_type = "t3.micro"
            port_no = 5672
        },
        catalogue = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        cart = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        user = {
            instance_type = "t3.micro"
            port_no =8080
        },
        shipping = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        payment = {
            instance_type = "t3.micro"
            port_no = 8080
        }
        frontend = {
            instance_type = "t3.micro"
            port_no = 8080
        }

         
    }
}

variable "ami_id" {
    default = "ami-0055977a6e828a4f4"
}

variable "project" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}

variable "zone_id" {
    default = "Z08201822DLYEN8YY7HD"
}

variable "domain_name" {
    default = "sdaws1.store"
}