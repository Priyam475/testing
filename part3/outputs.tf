output "flask_backend_ip" {
  value = aws_instance.flask_server.public_ip
}

output "express_frontend_ip" {
  value = aws_instance.express_server.public_ip
}
