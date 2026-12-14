# Estos valores permiten componer el backend remoto y construir políticas de acceso
# sin duplicar nombres ni reconstruir ARN fuera del módulo que crea los recursos.

output "state_bucket_id" {
  description = "Identificador del bucket S3 que almacena el estado remoto de Terraform para el ambiente."
  value       = aws_s3_bucket.state.id
}

output "state_bucket_arn" {
  description = "ARN del bucket de estado, utilizado para conceder permisos mínimos sobre el almacenamiento del estado."
  value       = aws_s3_bucket.state.arn
}

output "lock_table_name" {
  description = "Nombre de la tabla DynamoDB que serializa las operaciones de Terraform mediante bloqueos de estado."
  value       = aws_dynamodb_table.state_lock.name
}

output "lock_table_arn" {
  description = "ARN de la tabla de bloqueos, expuesto para definir permisos de lectura y escritura del bloqueo."
  value       = aws_dynamodb_table.state_lock.arn
}