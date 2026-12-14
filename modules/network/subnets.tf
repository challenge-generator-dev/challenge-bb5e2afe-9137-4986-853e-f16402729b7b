locals {
  subnet_keys = sort(keys(var.subnet_definitions))

  subnet_cidr_is_valid = {
    for key, definition in var.subnet_definitions :
    key => can(cidrhost(definition.cidr_block, 0))
  }

  subnet_prefix_lengths = {
    for key, definition in var.subnet_definitions :
    key => try(tonumber(split("/", definition.cidr_block)[1]), 0)
  }

  # Se convierte cada dirección de red a un entero de 32 bits para comparar
  # rangos sin depender de funciones externas ni de recursos ya creados.
  subnet_network_octets = {
    for key, definition in var.subnet_definitions :
    key => [
      for octet in split(".", try(cidrhost(definition.cidr_block, 0), "0.0.0.0")) :
      tonumber(octet)
    ]
  }

  subnet_network_numbers = {
    for key, octets in local.subnet_network_octets :
    key => octets[0] * 16777216 + octets[1] * 65536 + octets[2] * 256 + octets[3]
  }

  subnet_vpc_is_valid = can(cidrhost(var.vpc_cidr, 0))

  subnet_vpc_prefix_length = try(tonumber(split("/", var.vpc_cidr)[1]), 0)

  subnet_vpc_network_octets = [
    for octet in split(".", try(cidrhost(var.vpc_cidr, 0), "0.0.0.0")) :
    tonumber(octet)
  ]

  subnet_vpc_network_number = (
    local.subnet_vpc_network_octets[0] * 16777216 +
    local.subnet_vpc_network_octets[1] * 65536 +
    local.subnet_vpc_network_octets[2] * 256 +
    local.subnet_vpc_network_octets[3]
  )

  subnet_vpc_block_size = pow(2, 32 - local.subnet_vpc_prefix_length)

  # Cada par se evalúa enmascarado al prefijo más corto: si comparten red,
  # los bloques se solapan aunque sus direcciones de red sean distintas.
  subnet_pairs = [
    for pair in setproduct(local.subnet_keys, local.subnet_keys) :
    pair
    if pair[0] < pair[1]
  ]

  overlapping_subnet_pairs = [
    for pair in local.subnet_pairs :
    pair
    if local.subnet_cidr_is_valid[pair[0]] && local.subnet_cidr_is_valid[pair[1]] &&
    floor(local.subnet_network_numbers[pair[0]] / pow(2, 32 - min(local.subnet_prefix_lengths[pair[0]], local.subnet_prefix_lengths[pair[1]]))) ==
    floor(local.subnet_network_numbers[pair[1]] / pow(2, 32 - min(local.subnet_prefix_lengths[pair[0]], local.subnet_prefix_lengths[pair[1]])))
  ]

  subnets_outside_vpc = local.subnet_vpc_is_valid ? [
    for key in local.subnet_keys :
    key
    if !local.subnet_cidr_is_valid[key] ||
    local.subnet_prefix_lengths[key] < local.subnet_vpc_prefix_length ||
    floor(local.subnet_network_numbers[key] / local.subnet_vpc_block_size) != floor(local.subnet_vpc_network_number / local.subnet_vpc_block_size)
  ] : []
}

resource "aws_subnet" "tiered" {
  # TODO(reto): implementa este bloque
}

# Alias de lectura para las salidas del módulo: refleja las subredes de esta
# pieza sin crear instancias adicionales ni alterar el contrato de for_each.
data "aws_subnet" "this" {
  for_each = aws_subnet.tiered

  id   = each.value.id
  tags = each.value.tags
}