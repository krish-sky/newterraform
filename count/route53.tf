resource "aws_route53_record" "www" {
    count = 3
  zone_id = var.zone_id
  name    = "${var.instance[count.index]}.${var.domain_name}"          # mongodb.jyothiy.online
  type    = "A"
  ttl     = "1"
  records = [aws_instance.web[count.index].private_ip]
}
