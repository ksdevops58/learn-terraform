module "ec2" {
    #source = "../terraform-aws-instance"
    source = "git::https://github.com/ksdevops58/terraform-aws-instance.git?ref=main"
    project = "roboshop"
    environment = "dev"
    component = "mongodb"
    sg_ids = ["sg-06c6876ea50d15690"]
}