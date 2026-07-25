resource "aws_instance" "modules_example" {
    ami = local.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = var.security_group_values
    

    tags= merge (
        var.ec2_tags,
        local.common_tags,
        {
            Name ="${var.Project}-${var.environment}-${var.component}"
        }
    )
        
}

