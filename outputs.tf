output "public_ip" {
  description = "IP publique de l'instance applicative"
  value       = aws_instance.app.public_ip
}

output "security_group_id" {
  value = aws_security_group.app.id
}
