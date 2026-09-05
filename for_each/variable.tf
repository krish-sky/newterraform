/* variable "instances" {
    type = map
    default = {
        mongodb = "t3.micro"
        sql = "t3.small"
        rabbitmq = "t3.micro"
        shipping = "t3.small"
    }
}
 */

variable "instances" {
    type = list
    default = [ "mongodb", "redis", "rabbitmq"]
}


variable "zone_id" {
    default = "Z01562281MA12MBQ767HT"
}

variable "domain_name" {
    default = "jyothiy.online"
}
