# Security group del servicio de notificaciones.
# El modulo de red (modules/network) es el dueno de la VPC: aqui solo consumimos
# su identificador y su CIDR a traves de las salidas del modulo, sin consultar
# el recurso directamente. El ingreso permanece cerrado por omision; cada
# apertura opcional debe declarar puerto y CIDR IPv4 validos.

variable "compute_optional_ingress_rules" {
  description = "Reglas de ingreso opcionales para el servicio; cada clave identifica una regla y cada valor define puerto, CIDR IPv4 y descripcion."
  type = map(object({
    port        = number
    cidr_blocks = list(string)
    description = optional(string, "Ingreso opcional administrado por el modulo de computo")
  }))
  default  = {}
  nullable = false

  validation {
    condition = alltrue([
      for rule in values(var.compute_optional_ingress_rules) :
      rule.port == floor(rule.port) && rule.port >= 1 && rule.port <= 65535
    ])
    error_message = "Cada puerto de ingreso debe ser un numero entero entre 1 y 65535."
  }

  validation {
    condition = alltrue([
      for rule in values(var.compute_optional_ingress_rules) :
      length(rule.cidr_blocks) > 0 && alltrue([
        for cidr in rule.cidr_blocks :
        can(cidrnetmask(cidr)) && !strcontains(cidr, ":")
      ])
    ])
    error_message = "Cada regla debe contener al menos un bloque CIDR IPv4 valido; no se aceptan valores vacios ni redes IPv6."
  }
}

resource "aws_security_group" "notifications" {
  name_prefix = "notifications-compute-"
  description = "Security group sin ingreso publico por defecto para la instancia del servicio de notificaciones."
  vpc_id      = var.vpc_id

  tags = merge(
    local.instance_tags,
    {
      Name      = "notifications-compute-sg"
      Component = "compute"
    }
  )

  dynamic "ingress" {
    for_each = var.compute_optional_ingress_rules

    content {
      description = ingress.value.description
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = "tcp"
      cidr_blocks = ingress.value.cidr_blocks
    }
  }

  egress {
    description = "HTTPS saliente para repositorios, administracion remota y servicios AWS."
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "HTTP saliente para repositorios de paquetes que no ofrecen HTTPS."
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Resolucion DNS UDP contra el resolver de la VPC."
    from_port   = 53
    to_port     = 53
    protocol    = "udp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    description = "Resolucion DNS TCP contra el resolver de la VPC."
    from_port   = 53
    to_port     = 53
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  lifecycle {
    create_before_destroy = true
  }
}