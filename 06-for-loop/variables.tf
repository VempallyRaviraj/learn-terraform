variable "environment" {
    default = "dev"
}
variable "project" {
    default = "roboshop"
}


variable "ami_id" {
  type        = string
  default     = "ami-0055977a6e828a4f4"
  description = "AMI ID of the instance"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Instance type of EC2"

  validation {
    # returns true if var.environment_typenment is one of the items  in the list
    condition = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "Instance type must be one of t3.micro, t3.small, t3.medium or t3.large."
  } 
}

variable "instances" {
    type = map
    default = {
        mongodb = {
            "instance_type" = "t3.micro"
            port = 27017
        },
        redis = {
            "instance_type" = "t3.micro"
            port = 6379
        }
    }
}

variable "zone_id" {
    default = "Z04941153NDEVSC5CAM9O"
}

variable "domain_name" {
  default = "joindevsecops.shop"
}