resource "aws_instance" "locals_demo" {
    ami = "ami-0055977a6e828a4f4"
    instance_type = "local.instance_type"
    vpc_security_group_ids = [aws_security_group.local_demo.id]
    tags = local.ec2_tags
}
resource "aws_security_group" "locals_demo" {
    name = "web"
    description = "Allow all TLS inbound and outbound traffic"
    ingress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port =0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]

    }

    tags = {
        name = "roboshop-web"

    }
}