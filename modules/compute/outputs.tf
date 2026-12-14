# Estos valores permiten verificar el aprovisionamiento y componer los
# recursos dependientes sin reconstruir identificadores fuera del modulo.

output "instance_id" {
  description = "Identificador de la instancia EC2 que ejecuta el servicio de notificaciones."
  value       = aws_instance.notifications.id
}

output "instance_private_ip" {
  description = "Direccion IP privada asignada a la instancia dentro de la subred de computo."
  value       = aws_instance.notifications.private_ip
}

output "security_group_id" {
  description = "Identificador del security group creado para controlar el trafico de la instancia."
  value       = aws_security_group.notifications.id
}

output "instance_security_group_ids" {
  description = "Security groups efectivamente asociados a la instancia, incluidos los proporcionados externamente al modulo."
  value       = sort(tolist(aws_instance.notifications.vpc_security_group_ids))
}