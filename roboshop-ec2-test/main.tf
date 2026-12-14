module "ec2" {
    #source = "../terraform-aws-instance"
    source = "git::https://github.com/ksdevops58/learn-terraform/tree/main/terraform-aws-instance?ref=main"
    project = "roboshop"
    environment = "dev"
    component = "mongodb"
    sg_ids = ["sg-06c6876ea50d15690"]
}