resource "aws_instance" "roboshop"{
   #count = 10
    for_each = var.instances
    instance_type = each.value.instance_type
    ami = var.ami_id
    vpc_security_group_ids=[
                            aws_security_group.roboshop-common.id,
                            aws_security_group.roboshop[each.key].id
    ]

    tags = {
    Name = "${var.project}-${var.environment}-${each.key}"
}

}


resource "aws_security_group" "roboshop-common" {
    name = "${var.project}-${var.environment}-common" #roboshop.dev.mongodb
    description = "A common SG for the instance of roboshop"

    egress  {

        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]

    }

    tags = {

        Name = "${var.project}-${var.environment}-common"
    }
}


resource "aws_security_group" "roboshop" {
    #count = 10
    for_each = var.instances
    name = "${var.project}-${var.environment}-${each.key}" #roboshop-dev-mongodb
    description = "A component SG for the instances of roboshop"

    ingress {

        from_port = each.value.port_no
        to_port = each.value.port_no
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {

        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks  = ["0.0.0.0/0"]
    }
        tags = {
            Name = "${var.project}-${var.environment}-${each.key}"
        }
}

























# resource "aws_instance" "web" {
#     ami = "ami-0055977a6e828a4f4"
#     instance_type = "t3.micro"
#     vpc_security_group_ids = [aws_security_group.web.id]
#     tags = {
#         Name = "roboshop-web"
#     }

# }

# resource "aws_security_group" "web" {
#     name = "web"
#     description = "Allow all TLS inbound and outbound traffic"
#     ingress {
#         from_port = 0
#         to_port = 0
#         protocol = "-1"
#         cidr_blocks = ["0.0.0.0/0"]
#     }

#     egress {
#         from_port = 0
#         to_port =0
#         protocol = "-1"
#         cidr_blocks = ["0.0.0.0/0"]

#     }

#     tags = {
#         name = "roboshop-web"

#     }
# }