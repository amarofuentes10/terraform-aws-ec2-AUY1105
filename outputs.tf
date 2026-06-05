output "instance_id" {
  description = "El ID de la instancia EC2 creada"
  value       = aws_instance.server.id
}

output "instance_ip" {
  description = "La direccion IP publica de la instancia EC2"
  value       = aws_instance.server.public_ip
}