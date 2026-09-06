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


variable "fruits" {
    type = list(string)
    default = [ "mongo", "apple", "banana", "orange"]
}

variable "fruits_set" {
    type = set(string)
    default = [ "mongo", "apple", "banana", "orange", "apple" ]
}