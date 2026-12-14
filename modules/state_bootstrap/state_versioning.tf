locals {
  requested_bucket_id = var.state_bucket_id == null ? "" : trimspace(var.state_bucket_id)
  versioning_status   = var.versioning_status == null ? "" : upper(trimspace(var.versioning_status))

  # Se admite un bucket externo explícito; cuando no se proporciona referencia,
  # el versionado se aplica al bucket de estado creado por este mismo módulo.
  state_bucket_reference = (
    local.requested_bucket_id != ""
    ? local.requested_bucket_id
    : aws_s3_bucket.terraform_state.id
  )
}

# Recurso único de versionado para el bucket que custodia el estado. Mantener
# el versionado separado del bucket permite aplicarlo también sobre una
# referencia externa sin duplicar la definición del almacenamiento.
resource "aws_s3_bucket_versioning" "terraform_state" {
  # TODO(reto): implementa este bloque
}