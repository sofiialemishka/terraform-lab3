output "ec2_public_ip" {
  description = "Публічна IP адреса сервера"
  value       = aws_instance.web_server.public_ip
}

output "website_url" {
  description = "URL вебсайту"
  value       = "http://${aws_instance.web_server.public_ip}:${var.web_port}"
}
