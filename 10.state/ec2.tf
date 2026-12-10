    resource "aws_instance" "state_demo_s3" {
    ami = data.aws_ami.joindevops.id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.state_demo_s3.id]

    tags = var.ec2_tags


}

resource "aws_security_group" "state_demo_s3" {
    name = "mongodb"
    description = "Allow all TLS inbound and outbound traffic"
    ingress {
        from_port = var.from_port
        to_port = 0
        protocol = "-1"
        cidr_blocks = var.cidr
    }

    egress {
        from_port = 0
        to_port =0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]

    }

    tags = {
        name = "roboshop-state_demo-demo-s3"

    }
}