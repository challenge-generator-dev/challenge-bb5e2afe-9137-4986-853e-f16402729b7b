locals {
  state_bucket_name   = var.state_bucket_name == null ? "" : trimspace(var.state_bucket_name)
  state_bucket_region = var.aws_region == null ? "" : trimspace(var.aws_region)

  # Las etiquetas del servicio se combinan con metadatos de gobierno para que
  # el bucket pueda inventariarse sin perder la trazabilidad del ambiente.
  state_bucket_tags = merge(
    var.tags == null ? {} : var.tags,
    {
      Name      = local.state_bucket_name
      ManagedBy = "terraform"
      Purpose   = "terraform-remote-state"
    }
  )
}

# Bucket único que almacena el estado remoto del servicio. Se mantiene fuera
# de la red y del cómputo: su único propósito es custodiar los archivos de
# estado y sus versiones. force_destroy = false impide que un destroy elimine
# objetos de estado; el versionado (state_versioning.tf) conserva el historial.
resource "aws_s3_bucket" "terraform_state" {
  # TODO(reto): implementa este bloque
}