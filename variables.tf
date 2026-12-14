variable "region" {
  description = "Región de AWS donde se aprovisionan la red, el cómputo y el estado remoto."
  type        = string
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]$", var.region))
    error_message = "La región debe tener un formato AWS válido, por ejemplo us-east-1 o eu-west-1."
  }
}

variable "aws_region" {
  description = "Nombre alternativo de la región utilizado por la composición raíz y los módulos que la reciben explícitamente."
  type        = string
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]$", var.aws_region))
    error_message = "La región debe tener un formato AWS válido, por ejemplo us-east-1 o eu-west-1."
  }
}

variable "environment" {
  description = "Ambiente de despliegue. Controla el nombrado y las etiquetas comunes de los recursos."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "El ambiente debe ser dev, qa, staging o prod."
  }
}

variable "owner" {
  description = "Equipo o persona responsable de la infraestructura, propagado mediante etiquetas."
  type        = string
  default     = "platform-team"

  validation {
    condition     = length(trimspace(var.owner)) > 0 && length(var.owner) <= 128
    error_message = "El propietario no puede estar vacío ni superar 128 caracteres."
  }
}

variable "service_name" {
  description = "Nombre lógico del servicio de notificaciones, usado como prefijo de los recursos."
  type        = string
  default     = "notifications"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,30}[a-z0-9]$", var.service_name))
    error_message = "El nombre del servicio debe usar minúsculas, números y guiones, con una longitud de 3 a 32 caracteres."
  }
}

variable "project_name" {
  description = "Nombre del proyecto al que pertenece el servicio; se incorpora a las etiquetas comunes."
  type        = string
  default     = "notifications"

  validation {
    condition     = length(trimspace(var.project_name)) > 0
    error_message = "El nombre del proyecto no puede estar vacío."
  }
}

variable "name_prefix" {
  description = "Prefijo de nombrado para recursos que no pueden derivarlo únicamente del servicio y el ambiente."
  type        = string
  default     = "notifications-dev"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,40}[a-z0-9]$", var.name_prefix))
    error_message = "El prefijo debe contener únicamente minúsculas, números y guiones."
  }
}

variable "state_bucket_name" {
  description = "Nombre del bucket S3 dedicado al estado remoto de Terraform. Debe ser globalmente único en AWS."
  type        = string
  default     = "notifications-dev-terraform-state"

  validation {
    condition = (
      length(var.state_bucket_name) >= 3 &&
      length(var.state_bucket_name) <= 63 &&
      can(regex("^[a-z0-9][a-z0-9.-]*[a-z0-9]$", var.state_bucket_name)) &&
      !can(regex("[.]{2}", var.state_bucket_name)) &&
      !can(regex("^[0-9]+[.][0-9]+[.][0-9]+[.][0-9]+$", var.state_bucket_name))
    )
    error_message = "El bucket debe cumplir las reglas de nombrado S3: 3-63 caracteres, minúsculas, números, puntos o guiones, sin puntos consecutivos."
  }
}

variable "remote_state_bucket_name" {
  description = "Nombre del bucket de estado utilizado por los componentes que consumen la configuración remota."
  type        = string
  default     = "notifications-dev-terraform-state"

  validation {
    condition = (
      length(var.remote_state_bucket_name) >= 3 &&
      length(var.remote_state_bucket_name) <= 63 &&
      can(regex("^[a-z0-9][a-z0-9.-]*[a-z0-9]$", var.remote_state_bucket_name)) &&
      !can(regex("[.]{2}", var.remote_state_bucket_name))
    )
    error_message = "El bucket remoto debe tener un nombre S3 válido."
  }
}

variable "state_bucket" {
  description = "Alias del nombre del bucket que almacena el estado, para composiciones que usan una entrada corta."
  type        = string
  default     = "notifications-dev-terraform-state"

  validation {
    condition     = length(var.state_bucket) >= 3 && can(regex("^[a-z0-9][a-z0-9.-]*[a-z0-9]$", var.state_bucket))
    error_message = "El bucket de estado debe tener un nombre S3 válido."
  }
}

variable "state_bucket_region" {
  description = "Región en la que reside el bucket de estado; debe coincidir con la región configurada para el backend."
  type        = string
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]$", var.state_bucket_region))
    error_message = "La región del estado debe tener un formato AWS válido."
  }
}

variable "state_lock_table_name" {
  description = "Tabla DynamoDB que serializa las operaciones de Terraform sobre el estado remoto."
  type        = string
  default     = "notifications-dev-terraform-locks"

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]{3,255}$", var.state_lock_table_name))
    error_message = "La tabla de bloqueo debe tener entre 3 y 255 caracteres alfanuméricos, puntos, guiones o guiones bajos."
  }
}

variable "remote_state_lock_table_name" {
  description = "Nombre de la tabla de bloqueo consumida por la configuración del estado remoto."
  type        = string
  default     = "notifications-dev-terraform-locks"

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]{3,255}$", var.remote_state_lock_table_name))
    error_message = "La tabla remota de bloqueo debe tener un nombre DynamoDB válido."
  }
}

variable "lock_table_name" {
  description = "Alias del nombre de la tabla DynamoDB usada para bloquear el estado durante cada operación."
  type        = string
  default     = "notifications-dev-terraform-locks"

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]{3,255}$", var.lock_table_name))
    error_message = "La tabla de bloqueo debe tener un nombre DynamoDB válido."
  }
}

variable "state_bucket_force_destroy" {
  description = "Controla el borrado forzado del bucket de estado. Se mantiene deshabilitado para proteger el historial."
  type        = bool
  default     = false

  validation {
    condition     = var.state_bucket_force_destroy == false
    error_message = "force_destroy debe permanecer en false para impedir la destrucción accidental del estado."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR principal de la VPC del servicio de notificaciones."
  type        = string
  default     = "10.20.0.0/16"

  validation {
    condition = (
      can(cidrnetmask(var.vpc_cidr)) &&
      tonumber(split("/", var.vpc_cidr)[1]) >= 16 &&
      tonumber(split("/", var.vpc_cidr)[1]) <= 24
    )
    error_message = "La VPC debe usar un CIDR IPv4 válido con un prefijo entre /16 y /24."
  }
}

variable "vpc_cidr_block" {
  description = "Alias del bloque CIDR principal de la VPC utilizado por la composición de red."
  type        = string
  default     = "10.20.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr_block))
    error_message = "El CIDR de la VPC debe ser un bloque IPv4 válido."
  }
}

variable "availability_zones" {
  description = "Zonas de disponibilidad donde se distribuyen las subredes públicas y privadas."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]

  validation {
    condition = (
      length(var.availability_zones) >= 2 &&
      length(var.availability_zones) == length(distinct(var.availability_zones)) &&
      alltrue([for zone in var.availability_zones : can(regex("^[a-z]{2}(-[a-z]+)+-[0-9][a-z]$", zone))])
    )
    error_message = "Deben indicarse al menos dos zonas de disponibilidad válidas y sin duplicados."
  }
}

variable "public_subnet_cidrs" {
  description = "Bloques CIDR de las subredes públicas, ordenados de forma coherente con las zonas de disponibilidad."
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]

  validation {
    condition = (
      length(var.public_subnet_cidrs) >= 2 &&
      alltrue([for cidr in var.public_subnet_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "Deben definirse al menos dos CIDR IPv4 válidos para las subredes públicas."
  }
}

variable "private_subnet_cidrs" {
  description = "Bloques CIDR de las subredes privadas donde se ubica el cómputo sin exposición directa."
  type        = list(string)
  default     = ["10.20.11.0/24", "10.20.12.0/24"]

  validation {
    condition = (
      length(var.private_subnet_cidrs) >= 2 &&
      alltrue([for cidr in var.private_subnet_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "Deben definirse al menos dos CIDR IPv4 válidos para las subredes privadas."
  }
}

variable "public_subnets" {
  description = "Lista de CIDR públicos consumida por composiciones que nombran las subredes por su nivel."
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]

  validation {
    condition     = length(var.public_subnets) >= 2 && alltrue([for cidr in var.public_subnets : can(cidrnetmask(cidr))])
    error_message = "Las subredes públicas deben contener CIDR IPv4 válidos."
  }
}

variable "private_subnets" {
  description = "Lista de CIDR privados consumida por composiciones que nombran las subredes por su nivel."
  type        = list(string)
  default     = ["10.20.11.0/24", "10.20.12.0/24"]

  validation {
    condition     = length(var.private_subnets) >= 2 && alltrue([for cidr in var.private_subnets : can(cidrnetmask(cidr))])
    error_message = "Las subredes privadas deben contener CIDR IPv4 válidos."
  }
}

variable "subnets" {
  description = "Definiciones de subredes indexadas por clave estable. Cada entrada declara CIDR, zona, nivel y asignación de IP pública."
  type = map(object({
    cidr_block              = string
    availability_zone       = string
    tier                    = string
    map_public_ip_on_launch = optional(bool)
  }))

  default = {
    public-a = {
      cidr_block              = "10.20.1.0/24"
      availability_zone       = "us-east-1a"
      tier                    = "public"
      map_public_ip_on_launch = true
    }
    public-b = {
      cidr_block              = "10.20.2.0/24"
      availability_zone       = "us-east-1b"
      tier                    = "public"
      map_public_ip_on_launch = true
    }
    private-a = {
      cidr_block              = "10.20.11.0/24"
      availability_zone       = "us-east-1a"
      tier                    = "private"
      map_public_ip_on_launch = false
    }
    private-b = {
      cidr_block              = "10.20.12.0/24"
      availability_zone       = "us-east-1b"
      tier                    = "private"
      map_public_ip_on_launch = false
    }
  }

  validation {
    condition = (
      length(var.subnets) >= 2 &&
      alltrue([
        for subnet in values(var.subnets) :
        can(cidrnetmask(subnet.cidr_block)) &&
        contains(["public", "private"], subnet.tier) &&
        can(regex("^[a-z]{2}(-[a-z]+)+-[0-9][a-z]$", subnet.availability_zone)) &&
        (subnet.tier != "private" || subnet.map_public_ip_on_launch != true)
      ])
    )
    error_message = "Cada subred debe tener un CIDR y zona válidos, un nivel public o private, y ninguna subred privada puede asignar IP pública automáticamente."
  }
}

variable "enable_nat_gateway" {
  description = "Habilita la salida a Internet de las subredes privadas mediante NAT administrado."
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  description = "Usa un único NAT Gateway para reducir costes en ambientes no productivos."
  type        = bool
  default     = true
}

variable "nat_gateway_count" {
  description = "Número máximo de NAT Gateways que la composición puede aprovisionar."
  type        = number
  default     = 1

  validation {
    condition     = var.nat_gateway_count >= 1 && var.nat_gateway_count <= 3 && floor(var.nat_gateway_count) == var.nat_gateway_count
    error_message = "El número de NAT Gateways debe ser un entero entre 1 y 3."
  }
}

variable "ami_id" {
  description = "AMI explícita para la instancia. Si es null, el módulo de cómputo resuelve una imagen aprobada mediante su fuente de datos."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.ami_id == null ? true : can(regex("^ami-[0-9a-f]{8,17}$", var.ami_id))
    error_message = "La AMI debe ser null o un identificador con formato ami- seguido de 8 a 17 caracteres hexadecimales."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 que ejecuta el servicio de notificaciones."
  type        = string
  default     = "t3.micro"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*[.][a-z0-9]+$", var.instance_type))
    error_message = "El tipo de instancia debe tener un formato AWS válido, por ejemplo t3.micro o m7i.large."
  }
}

variable "service_port" {
  description = "Puerto TCP en el que el servicio de notificaciones acepta conexiones desde los orígenes autorizados."
  type        = number
  default     = 8080

  validation {
    condition     = var.service_port >= 1 && var.service_port <= 65535 && floor(var.service_port) == var.service_port
    error_message = "El puerto del servicio debe ser un entero entre 1 y 65535."
  }
}

variable "app_port" {
  description = "Alias del puerto de aplicación utilizado por la definición del grupo de seguridad."
  type        = number
  default     = 8080

  validation {
    condition     = var.app_port >= 1 && var.app_port <= 65535 && floor(var.app_port) == var.app_port
    error_message = "El puerto de aplicación debe ser un entero entre 1 y 65535."
  }
}

variable "allowed_ingress_cidrs" {
  description = "Orígenes IPv4 autorizados para alcanzar el puerto del servicio. No se permite exposición administrativa abierta."
  type        = list(string)
  default     = ["10.20.0.0/16"]

  validation {
    condition = (
      length(var.allowed_ingress_cidrs) > 0 &&
      alltrue([for cidr in var.allowed_ingress_cidrs : can(cidrnetmask(cidr))]) &&
      !contains(var.allowed_ingress_cidrs, "0.0.0.0/0")
    )
    error_message = "Los orígenes deben ser CIDR IPv4 válidos y no pueden incluir 0.0.0.0/0."
  }
}

variable "allowed_cidr_blocks" {
  description = "Alias de los bloques CIDR autorizados para el ingreso al servicio."
  type        = list(string)
  default     = ["10.20.0.0/16"]

  validation {
    condition     = length(var.allowed_cidr_blocks) > 0 && alltrue([for cidr in var.allowed_cidr_blocks : can(cidrnetmask(cidr))]) && !contains(var.allowed_cidr_blocks, "0.0.0.0/0")
    error_message = "Los bloques permitidos deben ser CIDR válidos y no pueden abrir el servicio a todo Internet."
  }
}

variable "ingress_cidr_blocks" {
  description = "Alias de los bloques de ingreso consumidos por la configuración del grupo de seguridad."
  type        = list(string)
  default     = ["10.20.0.0/16"]

  validation {
    condition     = length(var.ingress_cidr_blocks) > 0 && alltrue([for cidr in var.ingress_cidr_blocks : can(cidrnetmask(cidr))]) && !contains(var.ingress_cidr_blocks, "0.0.0.0/0")
    error_message = "Los bloques de ingreso deben ser CIDR válidos y no pueden incluir 0.0.0.0/0."
  }
}

variable "root_volume_size" {
  description = "Capacidad en GiB del volumen raíz de la instancia EC2."
  type        = number
  default     = 20

  validation {
    condition     = var.root_volume_size >= 8 && var.root_volume_size <= 16384 && floor(var.root_volume_size) == var.root_volume_size
    error_message = "El volumen raíz debe tener un tamaño entero entre 8 y 16384 GiB."
  }
}

variable "root_volume_size_gb" {
  description = "Alias de la capacidad del volumen raíz expresada en GiB."
  type        = number
  default     = 20

  validation {
    condition     = var.root_volume_size_gb >= 8 && var.root_volume_size_gb <= 16384
    error_message = "El volumen raíz debe tener un tamaño entre 8 y 16384 GiB."
  }
}

variable "volume_size" {
  description = "Alias de la capacidad del volumen de arranque consumida por composiciones de cómputo alternativas."
  type        = number
  default     = 20

  validation {
    condition     = var.volume_size >= 8 && var.volume_size <= 16384
    error_message = "El volumen debe tener un tamaño entre 8 y 16384 GiB."
  }
}

variable "root_volume_type" {
  description = "Tipo de volumen EBS para el arranque de la instancia."
  type        = string
  default     = "gp3"

  validation {
    condition     = contains(["gp2", "gp3", "io1", "io2"], var.root_volume_type)
    error_message = "El tipo de volumen debe ser gp2, gp3, io1 o io2."
  }
}

variable "volume_type" {
  description = "Alias del tipo de volumen EBS utilizado por la instancia."
  type        = string
  default     = "gp3"

  validation {
    condition     = contains(["gp2", "gp3", "io1", "io2"], var.volume_type)
    error_message = "El tipo de volumen debe ser gp2, gp3, io1 o io2."
  }
}

variable "root_volume_encrypted" {
  description = "Exige cifrado del volumen raíz para proteger el sistema operativo y los datos temporales."
  type        = bool
  default     = true

  validation {
    condition     = var.root_volume_encrypted == true
    error_message = "El volumen raíz debe permanecer cifrado."
  }
}

variable "root_volume_delete_on_termination" {
  description = "Indica si el volumen raíz se elimina al terminar la instancia."
  type        = bool
  default     = true
}

variable "root_volume_iops" {
  description = "IOPS aprovisionadas para volúmenes gp3, io1 o io2."
  type        = number
  default     = 3000

  validation {
    condition     = var.root_volume_iops >= 100 && var.root_volume_iops <= 64000 && floor(var.root_volume_iops) == var.root_volume_iops
    error_message = "Las IOPS deben ser un entero entre 100 y 64000."
  }
}

variable "root_volume_throughput" {
  description = "Rendimiento en MiB/s para un volumen gp3."
  type        = number
  default     = 125

  validation {
    condition     = var.root_volume_throughput >= 125 && var.root_volume_throughput <= 1000 && floor(var.root_volume_throughput) == var.root_volume_throughput
    error_message = "El rendimiento del volumen debe estar entre 125 y 1000 MiB/s."
  }
}

variable "key_name" {
  description = "Par de claves opcional para acceso de emergencia. El acceso administrativo habitual debe realizarse por SSM."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.key_name == null ? true : can(regex("^[A-Za-z0-9._-]{1,255}$", var.key_name))
    error_message = "El nombre del par de claves contiene caracteres no permitidos."
  }
}

variable "associate_public_ip_address" {
  description = "Controla la asignación de IP pública a la instancia. Debe permanecer deshabilitado por la ubicación privada."
  type        = bool
  default     = false

  validation {
    condition     = var.associate_public_ip_address == false
    error_message = "La instancia del servicio no debe recibir una dirección IP pública."
  }
}

variable "enable_detailed_monitoring" {
  description = "Habilita la monitorización detallada de la instancia para disponer de métricas con mayor resolución."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Etiquetas transversales aplicadas a los recursos que admiten etiquetado."
  type        = map(string)
  default = {
    Project   = "notifications"
    ManagedBy = "Terraform"
    CostCenter = "platform"
  }

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 &&
      length(trimspace(value)) > 0 &&
      !startswith(lower(key), "aws:")
    ])
    error_message = "Las etiquetas deben tener clave y valor no vacíos y no pueden usar el prefijo reservado aws:."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes adicionales que la composición puede combinar con ambiente, propietario y servicio."
  type        = map(string)
  default = {
    Project   = "notifications"
    ManagedBy = "Terraform"
    CostCenter = "platform"
  }

  validation {
    condition = alltrue([
      for key, value in var.common_tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0 && !startswith(lower(key), "aws:")
    ])
    error_message = "Las etiquetas comunes deben ser válidas y no pueden usar el prefijo reservado aws:."
  }
}

variable "vpc_id" {
  description = "Alias opcional de la VPC existente que se desea reutilizar."
  type        = string
  default     = null
}