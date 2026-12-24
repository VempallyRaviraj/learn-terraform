variable "ingress_rules" {
    default = {
        ssh = {
            port = 22
            cidr_blocks = ["0.0.0.0/0"]
            description = "opening port 22 from all ip for ssh access"
        },
        mysql = {
            port = 3306
            cidr_blocks = ["0.0.0.0/0"]
            description = "opening port 3306 from all ip for db access"
        },
        http = {
            port = 80
            cidr_blocks = ["0.0.0.0/0"]
            description = "opening port 80 from all ip for web access"
        },
        tcp = {
            port = 8081
            cidr_blocks = ["0.0.0.0/0"]
            description = "opening all tcp ports from all ip from "
        }
    }
}