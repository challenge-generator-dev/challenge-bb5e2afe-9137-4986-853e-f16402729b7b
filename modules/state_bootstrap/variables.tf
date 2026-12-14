# Entradas del módulo de estado. Los valores se mantienen deliberadamente
# separados de los recursos para que el mismo módulo pueda utilizarse en
# varios ambientes sin duplicar reglas de validación.

variable "aws_region" {
  description = "Región AWS donde se crean el bucket de estado y la tabla de bloqueos."
  type        = string
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]$", var.aws_region))
    error_message = "La región debe tener un formato AWS válido, por ejemplo us-east-1 o eu-west-1."
  }
}

variable "state_bucket_id" {
  description = "Identificador del bucket de estado ya existente que el módulo debe reutilizar; null crea uno nuevo."
  type        = string
  default     = null

  validation {
    condition = (
      var.state_bucket_id == null ||
      (
        length(var.state_bucket_id) >= 3 &&
        length(var.state_bucket_id) <= 63 &&
        can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.state_bucket_id))
      )
    )
    error_message = "El identificador del bucket de estado debe ser null o un nombre de bucket S3 válido."
  }
}

variable "bucket_name" {
  description = "Nombre del bucket S3 dedicado al estado remoto de Terraform."
  type        = string
  default     = "notifications-service-tfstate"

  validation {
    condition = (
      length(var.bucket_name) >= 3 &&
      length(var.bucket_name) <= 63 &&
      can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.bucket_name)) &&
      !strcontains(var.bucket_name, "..") &&
      !strcontains(var.bucket_name, ".-") &&
      !strcontains(var.bucket_name, "-.")
    )
    error_message = "El bucket debe tener entre 3 y 63 caracteres, usar minúsculas, números, puntos o guiones, y no puede comenzar ni terminar con punto o guion."
  }
}

variable "bucket_region" {
  description = "Región AWS donde se administra el bucket de estado y su tabla de bloqueos."
  type        = string
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]$", var.bucket_region))
    error_message = "La región debe tener un formato AWS válido, por ejemplo us-east-1 o eu-west-1."
  }
}

variable "existing_bucket_id" {
  description = "Identificador de un bucket de estado existente; null solicita la creación de uno nuevo."
  type        = string
  default     = null

  validation {
    condition = (
      var.existing_bucket_id == null ||
      (
        length(var.existing_bucket_id) >= 3 &&
        length(var.existing_bucket_id) <= 63 &&
        can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.existing_bucket_id))
      )
    )
    error_message = "La referencia al bucket existente debe ser null o un nombre de bucket S3 válido."
  }
}

variable "versioning_status" {
  description = "Estado de versionado requerido para conservar el historial de objetos del estado."
  type        = string
  default     = "Enabled"

  validation {
    condition     = contains(["Enabled", "Suspended"], var.versioning_status)
    error_message = "El versionado solo admite los valores Enabled o Suspended."
  }
}

variable "lock_table_name" {
  description = "Nombre de la tabla DynamoDB utilizada para serializar operaciones sobre el estado."
  type        = string
  default     = "notifications-service-tfstate-lock"

  validation {
    condition = (
      length(var.lock_table_name) >= 3 &&
      length(var.lock_table_name) <= 255 &&
      can(regex("^[A-Za-z0-9_.-]+$", var.lock_table_name))
    )
    error_message = "La tabla de bloqueos debe tener entre 3 y 255 caracteres y solo puede contener letras, números, punto, guion y guion bajo."
  }
}

variable "tags" {
  description = "Etiquetas comunes de ambiente, propietario y servicio aplicadas a los recursos de estado."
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
    error_message = "Las etiquetas deben tener claves no vacías de hasta 128 caracteres, valores de hasta 256 y no pueden usar el prefijo reservado aws:."
  }
}

# Alias de entrada para composiciones que nombran explícitamente el propósito
# del bucket. Se mantienen opcionales para no duplicar valores obligatorios.
variable "state_bucket_name" {
  description = "Alias opcional del nombre del bucket de estado para la composición raíz."
  type        = string
  default     = null
}

variable "state_bucket_region" {
  description = "Alias opcional de la región del bucket de estado."
  type        = string
  default     = null
}

variable "existing_state_bucket_id" {
  description = "Alias opcional de la referencia a un bucket de estado ya existente."
  type        = string
  default     = null
}

variable "dynamodb_table_name" {
  description = "Alias opcional del nombre de la tabla DynamoDB de bloqueos."
  type        = string
  default     = null
}

variable "state_lock_table_name" {
  description = "Alias opcional del nombre de la tabla de bloqueos del estado."
  type        = string
  default     = null
}

variable "table_name" {
  description = "Alias opcional del nombre de la tabla de bloqueos."
  type        = string
  default     = null
}