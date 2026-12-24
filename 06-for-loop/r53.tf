resource "aws_route53_record" "roboshop" {
  for_each =  aws_instance.roboshop#output will become input to r53
  zone_id = var.zone_id
  name    = "${each.key}.${var.domain_name}" #mongodb.joindevsecops.shop
  type    = "A"
  ttl     = 1
  records = [each.value.private_ip]
  allow_overwrite = true
}

resource "aws_route53_record" "frontend" {
  count = contains(keys(aws_instance.roboshop), "frontend") ? 1 : 0
  zone_id = var.zone_id
  name    = "${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [lookup(aws_instance.roboshop,"frontend").public_ip]
  allow_overwrite = true
}


