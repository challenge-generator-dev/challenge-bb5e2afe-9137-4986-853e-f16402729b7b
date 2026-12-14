# Entradas de red. La topología se expresa como datos para que las subredes
# puedan crearse con for_each sin convertir cada combinación en un recurso
# independiente.

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 asignado a la VPC del servicio de notificaciones."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition = (
      can(cidrhost(var.vpc_cidr, 0)) &&
      try(tonumber(element(split("/", var.vpc_cidr), 1)), 0) >= 16 &&
      try(tonumber(element(split("/", var.vpc_cidr), 1)), 0) <= 28
    )
    error_message = "La VPC debe usar un CIDR IPv4 válido con un prefijo entre /16 y /28."
  }
}

variable "existing_vpc_id" {
  description = "Identificador opcional de una VPC existente que debe reutilizarse en lugar de crear otra."
  type        = string
  default     = null

  validation {
    condition = (
      var.existing_vpc_id == null ||
      can(regex("^vpc-[a-z0-9]+$", var.existing_vpc_id))
    )
    error_message = "La referencia de VPC debe ser null o un identificador con formato vpc-xxxxxxxx."
  }
}

variable "subnets" {
  description = "Mapa de subredes por clave lógica. Cada entrada define CIDR, zona de disponibilidad y nivel public o private."
  type = map(object({
    cidr_block                       = optional(string)
    cidr                             = optional(string)
    availability_zone                = optional(string)
    az                               = optional(string)
    availability_zone_id             = optional(string)
    tier                             = optional(string)
    public                           = optional(bool)
    map_public_ip_on_launch          = optional(bool)
    name                             = optional(string)
    tags                             = optional(map(string), {})
    ipv6_cidr_block                  = optional(string)
    assign_ipv6_address_on_creation  = optional(bool)
    private_dns_hostname_type_on_launch = optional(string)
  }))
  default = {
    public_a = {
      cidr_block        = "10.0.1.0/24"
      availability_zone = "us-east-1a"
      tier              = "public"
      tags = {
        Tier = "public"
      }
    }
    private_a = {
      cidr_block        = "10.0.2.0/24"
      availability_zone = "us-east-1a"
      tier              = "private"
      tags = {
        Tier = "private"
      }
    }
  }

  validation {
    condition = alltrue([
      for key, subnet in var.subnets :
      can(regex("^[A-Za-z0-9_-]+$", key)) &&
      can(cidrhost(coalesce(subnet.cidr_block, subnet.cidr, ""), 0)) &&
      (
        contains(["public", "private"], lower(coalesce(subnet.tier, ""))) ||
        subnet.public != null
      ) &&
      (
        !coalesce(subnet.map_public_ip_on_launch, false) ||
        lower(coalesce(subnet.tier, "")) == "public" ||
        (subnet.tier == null && coalesce(subnet.public, false))
      )
    ])
    error_message = "Cada subred necesita una clave válida, un CIDR válido y un nivel public/private; solo las subredes públicas pueden asignar IP pública automáticamente."
  }
}

variable "nat_subnet_key" {
  description = "Clave de la subred pública donde se ubicaría el NAT gateway cuando esta capacidad esté habilitada."
  type        = string
  default     = null

  validation {
    condition = (
      var.nat_subnet_key == null ||
      can(regex("^[A-Za-z0-9_-]+$", var.nat_subnet_key))
    )
    error_message = "La clave de subred del NAT solo puede contener letras, números, guiones y guiones bajos."
  }
}

variable "enable_nat" {
  description = "Indica si la topología debe habilitar salida a Internet para las subredes privadas mediante NAT."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Etiquetas comunes aplicadas a la VPC, las subredes y los recursos de red asociados."
  type        = map(string)
  default     = {}

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(key) > 0 &&
      length(key) <= 128 &&
      length(value) <= 256 &&
      !startswith(lower(key), "aws:")
    ])
    error_message = "Las etiquetas de red deben tener claves y valores válidos y no pueden utilizar el prefijo reservado aws:."
  }
}

# Alias de composición. Permiten que la raíz use nombres más explícitos sin
# cambiar el contrato principal basado en subnets y existing_vpc_id.
variable "vpc_id" {
  description = "Alias opcional de la VPC existente que se desea reutilizar."
  type        = string
  default     = null
}

variable "existing_vpc" {
  description = "Alias opcional del identificador de la VPC existente."
  type        = string
  default     = null
}

variable "subnet_definitions" {
  description = "Alias opcional del mapa de definiciones de subredes."
  type        = map(any)
  default     = null
}

variable "subnet_map" {
  description = "Alias opcional del mapa de subredes por clave lógica."
  type        = map(any)
  default     = null
}

variable "subnet_config" {
  description = "Alias opcional de la configuración de subredes."
  type        = map(any)
  default     = null
}

variable "nat_enabled" {
  description = "Alias opcional del interruptor de habilitación del NAT."
  type        = bool
  default     = null
}

variable "nat_gateway_enabled" {
  description = "Alias opcional del interruptor del NAT gateway."
  type        = bool
  default     = null
}

variable "nat_subnet_id" {
  description = "Alias opcional del identificador de la subred pública usada por NAT."
  type        = string
  default     = null
}

variable "public_subnet_key" {
  description = "Alias opcional de la clave de subred pública usada por NAT."
  type        = string
  default     = null
}