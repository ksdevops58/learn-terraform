module "ec2" {
    source = "../terraform-aws-instance"
    project = "roboshop"
    environment = "dev"
    component = "mongodb"
    sg_ids = ["sg-06c6876ea50d15690"]
}