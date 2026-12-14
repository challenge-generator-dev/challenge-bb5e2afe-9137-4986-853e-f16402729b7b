locals {
  # Se normaliza la etiqueta de nivel para que los consumidores reciban claves
  # estables aunque la configuración de origen use mayúsculas o minúsculas.
  subnet_tier_by_key = {
    for key, subnet in aws_subnet.this :
    key => lower(try(subnet.tags["Tier"], try(subnet.tags["tier"], "untagged")))
  }

  subnet_tiers = sort(distinct(values(local.subnet_tier_by_key)))

  subnet_ids_by_tier = {
    for tier in local.subnet_tiers :
    tier => [
      for key in sort(keys(aws_subnet.this)) :
      aws_subnet.this[key].id
      if local.subnet_tier_by_key[key] == tier
    ]
  }

  private_subnet_keys = [
    for key in sort(keys(aws_subnet.this)) :
    key
    if local.subnet_tier_by_key[key] == "private"
  ]
}

output "vpc_id" {
  description = "Identificador de la VPC donde se despliegan las subredes y los recursos de cómputo del servicio."
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "Bloque CIDR asignado a la VPC, útil para construir reglas de red sin repetir la topología."
  value       = aws_vpc.this.cidr_block
}

output "subnet_ids_by_tier" {
  description = "Identificadores de subredes agrupados por nivel; cada lista conserva un orden determinista por clave."
  value       = local.subnet_ids_by_tier
}

output "private_subnet_ids" {
  description = "Identificadores de todas las subredes privadas disponibles para cargas sin exposición directa a Internet."
  value       = [for key in local.private_subnet_keys : aws_subnet.this[key].id]
}

output "private_subnet_id" {
  description = "Primera subred privada en orden determinista, seleccionada para ubicar la instancia del servicio."
  value       = aws_subnet.this[local.private_subnet_keys[0]].id

  precondition {
    condition     = length(local.private_subnet_keys) > 0
    error_message = "La red debe contener al menos una subred etiquetada con el nivel private antes de componer el cómputo."
  }
}