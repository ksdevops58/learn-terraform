resource "aws_route53_record" "roboshop" {
    for_each = aws_instance.roboshop
    zone_id = var.zone_id
    name = "${each.key}.${var.domain_name}"
    type = "A"
    ttl = 60
    records = [each.value.private_ip]
}


resource "aws_route53_record" "frontend" {
    count = contains(keys(var.instances),"frontend") ? 1 : 0
    zone_id = var.zone_id
    name = "${var.domain_name}"
    type = "A"
    ttl = 60
    records = [lookup(aws_instance.roboshop,"frontend").public_ip]
    allow_overwrite = true
}