locals {
  # Las funciones CIDR de Terraform distinguen un bloque mal formado de un
  # prefijo válido que no cumple la política de segmentación del servicio.
  vpc_cidr_is_valid = can(cidrnetmask(var.vpc_cidr)) && can(cidrhost(var.vpc_cidr, 0))

  vpc_prefix_length = try(tonumber(split("/", var.vpc_cidr)[1]), 0)
}

resource "aws_vpc" "notifications" {
  # TODO(reto): implementa este bloque
}

# Alias de lectura que mantiene estable el contrato de salida del módulo sin
# crear una segunda VPC: las salidas consumen siempre la red de esta pieza.
data "aws_vpc" "this" {
  id = aws_vpc.notifications.id
}