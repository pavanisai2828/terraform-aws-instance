locals {
    ami_id = data.aws_ami.join_devops.id
    common_tags = {
        Project = var.Project
        Environment = var.environment
        Component = var.component
    }
}