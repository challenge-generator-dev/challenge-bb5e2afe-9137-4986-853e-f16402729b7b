# Entradas del módulo de cómputo. Los valores se validan antes de construir
# el security group o la instancia para que los errores de red y de capacidad
# aparezcan durante la planificación y no como fallos parciales del proveedor.

variable "ami_id" {
  description = "AMI explícita para la instancia; null permite resolver una imagen aprobada mediante el módulo."
  type        = string
  default     = null

  validation {
    condition = (
      var.ami_id == null ||
      can(regex("^ami-[a-z0-9]{8,17}$", var.ami_id))
    )
    error_message = "La AMI debe ser null o un identificador con formato ami-xxxxxxxx."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 utilizado por el servicio de notificaciones."
  type        = string
  default     = "t3.micro"

  validation {
    condition = (
      length(var.instance_type) > 0 &&
      can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.instance_type))
    )
    error_message = "El tipo de instancia debe tener un formato AWS válido, por ejemplo t3.micro o m6i.large."
  }
}

variable "private_subnet_id" {
  description = "Identificador de la subred privada donde se ubica la instancia del servicio."
  type        = string
  default     = null

  validation {
    condition = (
      var.private_subnet_id == null ||
      can(regex("^subnet-[a-z0-9]+$", var.private_subnet_id))
    )
    error_message = "La subred privada debe ser null o un identificador con formato subnet-xxxxxxxx."
  }
}

variable "security_group_ids" {
  description = "Security groups adicionales que se adjuntan a la instancia además del grupo propio del servicio."
  type        = list(string)
  default     = []

  validation {
    condition = alltrue([
      for security_group_id in var.security_group_ids :
      can(regex("^sg-[a-z0-9]+$", security_group_id))
    ])
    error_message = "Cada security group debe tener un identificador con formato sg-xxxxxxxx."
  }
}

variable "vpc_id" {
  description = "Identificador de la VPC en la que se crean el security group y la instancia."
  type        = string
  default     = null

  validation {
    condition = (
      var.vpc_id == null ||
      can(regex("^vpc-[a-z0-9]+$", var.vpc_id))
    )
    error_message = "La VPC debe ser null o un identificador con formato vpc-xxxxxxxx."
  }
}

variable "vpc_security_group_ids" {
  description = "Security groups de la VPC que el módulo de cómputo puede reutilizar para la instancia del servicio."
  type        = list(string)
  default     = []

  validation {
    condition = alltrue([
      for security_group_id in var.vpc_security_group_ids :
      can(regex("^sg-[a-z0-9]+$", security_group_id))
    ])
    error_message = "Cada security group de la VPC debe tener un identificador con formato sg-xxxxxxxx."
  }
}

variable "vpc_cidr" {
  description = "CIDR de la VPC utilizado para delimitar el tráfico interno permitido hacia el servicio."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition = (
      can(cidrhost(var.vpc_cidr, 0)) &&
      try(tonumber(element(split("/", var.vpc_cidr), 1)), 0) >= 16 &&
      try(tonumber(element(split("/", var.vpc_cidr), 1)), 0) <= 28
    )
    error_message = "El CIDR de la VPC debe ser IPv4 válido y tener un prefijo entre /16 y /28."
  }
}

variable "service_port" {
  description = "Puerto TCP en el que el servicio de notificaciones recibe tráfico interno."
  type        = number
  default     = 8080

  validation {
    condition = (
      var.service_port == floor(var.service_port) &&
      var.service_port >= 1 &&
      var.service_port <= 65535
    )
    error_message = "El puerto del servicio debe ser un número entero entre 1 y 65535."
  }
}

variable "allowed_cidr_blocks" {
  description = "Bloques CIDR externos autorizados para alcanzar el puerto del servicio."
  type        = list(string)
  default     = []

  validation {
    condition = alltrue([
      for cidr_block in var.allowed_cidr_blocks :
      can(cidrhost(cidr_block, 0))
    ])
    error_message = "Todos los CIDR permitidos deben ser bloques IPv4 válidos, por ejemplo 10.20.0.0/16."
  }
}

variable "root_volume_size" {
  description = "Tamaño en GiB del volumen raíz cifrado de la instancia."
  type        = number
  default     = 20

  validation {
    condition = (
      var.root_volume_size == floor(var.root_volume_size) &&
      var.root_volume_size >= 8 &&
      var.root_volume_size <= 16384
    )
    error_message = "El volumen raíz debe ser un entero entre 8 y 16384 GiB."
  }
}

variable "tags" {
  description = "Etiquetas comunes de ambiente, propietario y servicio para los recursos de cómputo."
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
    error_message = "Las etiquetas de cómputo deben ser válidas y no pueden usar el prefijo reservado aws:."
  }
}

# Alias de composición para mantener compatibilidad con nombres habituales de
# los módulos de red y de seguridad sin duplicar la configuración principal.
variable "ami" {
  description = "Alias opcional del identificador de AMI."
  type        = string
  default     = null
}

variable "instance_ami" {
  description = "Alias opcional de la AMI de la instancia."
  type        = string
  default     = null
}

variable "subnet_id" {
  description = "Alias opcional del identificador de la subred privada."
  type        = string
  default     = null
}

variable "security_groups" {
  description = "Alias opcional de la lista de security groups adicionales."
  type        = list(string)
  default     = []
}

variable "vpc_cidr_block" {
  description = "Alias opcional del bloque CIDR de la VPC."
  type        = string
  default     = null
}

variable "app_port" {
  description = "Alias opcional del puerto de aplicación."
  type        = number
  default     = null
}

variable "application_port" {
  description = "Alias opcional del puerto expuesto por la aplicación."
  type        = number
  default     = null
}

variable "allowed_cidrs" {
  description = "Alias opcional de los CIDR autorizados para el ingreso al servicio."
  type        = list(string)
  default     = []
}

variable "allowed_ingress_cidrs" {
  description = "Alias opcional de los CIDR de ingreso permitidos."
  type        = list(string)
  default     = []
}

variable "ingress_cidr_blocks" {
  description = "Alias opcional de los bloques CIDR de ingreso."
  type        = list(string)
  default     = []
}

variable "ingress_cidrs" {
  description = "Alias opcional de los CIDR de ingreso al servicio."
  type        = list(string)
  default     = []
}

variable "root_volume_size_gb" {
  description = "Alias opcional del tamaño del volumen raíz expresado en GiB."
  type        = number
  default     = null
}

variable "volume_size" {
  description = "Alias opcional del tamaño del volumen raíz."
  type        = number
  default     = null
}