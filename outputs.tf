output  "public_ip" {
  value       = aws_instance.modules_example.public_ip
}

output  "private_ip" {
  value       = aws_instance.modules_example.private_ip
}