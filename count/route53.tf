resource "aws_route53_record" "www" {
    count = 3
  zone_id = var.zone_id
  name    = "${var.instances[count.index]}.${var.domain_name}"          # mongodb.jyothiy.online
  type    = "A"
  ttl     = "1"
  records = [aws_instance.web[count.index].private_ip]
}


#roboshop.krishnasky.online public_ip
# As part of function 
resource "aws_route53_record" "www" {
  zone_id = var.zone_id
  name    = "$roboshop.${var.domain_name}"          # mongodb.jyothiy.online
  type    = "A"
  ttl     = "1"
  records = [aws_instance.web[index(var.instances, "frontend")].private_ip]
}
 