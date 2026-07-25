variable "Project" {

}

variable "environment" {

}

variable "component" {
    type = string
  
}

variable "instance_type" {
    default = "t3.micro"
    type = string
    validation {
      condition = contains(["t3.micro","t3.small","t3.medium"], var.instance_type)
      error_message = "Instance type should be either t3.small or t3.micro"

    }
  
}

variable "security_group_values" {
    type=list
  
}

variable "ec2_tags" {
  type=map
  default = {}
}