# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/state_bootstrap/state_bucket.tf` — La pieza p1 (fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/state_bootstrap/state_versioning.tf` — La pieza p2 (fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/vpc.tf` — La pieza p3 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/subnets.tf` — La pieza p4 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/compute/instance.tf` — La pieza p5 (fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Lo que le falta a este proyecto

Esto NO lo tenes que adivinar: salio de comparar el proyecto contra la arquitectura declarada del reto y de un analisis estatico del codigo. Completalo TODO.

### Archivos que la arquitectura del reto declara y no estan

Creálos con implementacion real, en la capa que les corresponde:

- `outputs.tf`
- `backend.tf`

### Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/state_bootstrap init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/state_bootstrap validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform (corrida e2e c2-3)

### Misión / candidato
Versionar la infraestructura del servicio de notificaciones

### Reto
- Tema: Infraestructura como codigo con Terraform
- Seniority: advanced-l2
- Tipo: practical
- Título: Aprovisionamiento de infraestructura con Terraform para el servicio de notificaciones
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración inicial de Terraform — objetivo: Configurar el entorno de Terraform para trabajar con AWS. — entregable (NO resolver): Configuración de Terraform lista para ser ejecutada.
- Fase 2: Definición de la VPC y subredes — objetivo: Definir la red VPC con subredes públicas y privadas. — entregable (NO resolver): Definición de la VPC y subredes en el archivo de Terraform.
- Fase 3: Aprovisionamiento de la instancia EC2 — objetivo: Aprovisionar una instancia EC2 dentro de la VPC. — entregable (NO resolver): Recurso aws_instance.notifications declarado en HCL y evidencia de su prueba con el proveedor AWS simulado.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: modules/state_bootstrap/outputs.tf ===
# Estos valores permiten componer el backend remoto y construir políticas de acceso
# sin duplicar nombres ni reconstruir ARN fuera del módulo que crea los recursos.

output "state_bucket_id" {
  description = "Identificador del bucket S3 que almacena el estado remoto de Terraform para el ambiente."
  value       = aws_s3_bucket.state.id
}

output "state_bucket_arn" {
  description = "ARN del bucket de estado, utilizado para conceder permisos mínimos sobre el almacenamiento del estado."
  value       = aws_s3_bucket.state.arn
}

output "lock_table_name" {
  description = "Nombre de la tabla DynamoDB que serializa las operaciones de Terraform mediante bloqueos de estado."
  value       = aws_dynamodb_table.state_lock.name
}

output "lock_table_arn" {
  description = "ARN de la tabla de bloqueos, expuesto para definir permisos de lectura y escritura del bloqueo."
  value       = aws_dynamodb_table.state_lock.arn
}

// === ARCHIVO: modules/network/outputs.tf ===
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

// === ARCHIVO: modules/state_bootstrap/state_bucket.tf ===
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

// === ARCHIVO: modules/state_bootstrap/state_versioning.tf ===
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

// === ARCHIVO: modules/network/vpc.tf ===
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

// === ARCHIVO: modules/network/subnets.tf ===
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

// === ARCHIVO: modules/compute/instance.tf ===
locals {
  approved_instance_types = ["t3.micro", "t3.small", "t3.medium"]

  # Una AMI explícita siempre se valida; null delega la resolución al parámetro
  # público de Amazon Linux 2023 administrado por el módulo.
  resolved_ami_id = var.ami_id == null ? data.aws_ssm_parameter.al2023_ami.value : trimspace(var.ami_id)

  injected_security_group_ids = var.vpc_security_group_ids == null ? [] : tolist(var.vpc_security_group_ids)
  instance_security_group_ids = distinct(concat(
    [aws_security_group.notifications.id],
    local.injected_security_group_ids
  ))

  instance_tags = merge(
    {
      Name      = "notifications"
      ManagedBy = "Terraform"
    },
    var.tags == null ? {} : var.tags
  )
}

resource "aws_instance" "notifications" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: tests/acceptance/f1.tftest.hcl ===
# Pruebas de aceptación de la fase f1 para el módulo de bootstrap de estado.
# El proveedor AWS se ejecuta simulado: no se requieren credenciales, red ni servicios reales.

mock_provider "aws" {}

variables {
  aws_region        = "us-east-1"
  state_bucket_name = "notification-service-dev-tfstate"
  state_bucket_id   = "notification-service-dev-tfstate"
  versioning_status = "Enabled"

  tags = {
    Environment = "dev"
    Owner       = "platform-team"
    Service     = "notifications"
  }
}

run "state_bucket_matches_validated_configuration" {
  command = plan

  module {
    source = "./modules/state_bootstrap"
  }

  assert {
    condition     = aws_s3_bucket.terraform_state.bucket == var.state_bucket_name
    error_message = "El bucket de estado debe usar exactamente el nombre validado en var.state_bucket_name."
  }

  assert {
    condition     = aws_s3_bucket.terraform_state.force_destroy == false
    error_message = "El bucket de estado no debe destruir objetos al eliminarse: force_destroy debe ser false."
  }

  assert {
    condition = alltrue([
      for key, value in var.tags :
      lookup(aws_s3_bucket.terraform_state.tags, key, null) == value
    ])
    error_message = "El bucket de estado debe conservar las etiquetas de ambiente, propietario y servicio."
  }
}

run "invalid_state_bucket_name_is_rejected" {
  command = plan

  module {
    source = "./modules/state_bootstrap"
  }

  variables {
    state_bucket_name = ""
  }

  expect_failures = [
    var.state_bucket_name,
  ]
}

run "state_bucket_creation_failure_is_not_hidden" {
  command = apply

  module {
    source = "./modules/state_bootstrap"
  }

  # Los proveedores simulados no inyectan errores de API. Para reproducir una
  # creación rechazada por AWS (por ejemplo AccessDenied), se sustituye la
  # respuesta del bucket por una sin identidad; la poscondición del recurso
  # debe hacer fallar la ejecución en lugar de publicar el bucket como creado.
  override_resource {
    target = aws_s3_bucket.terraform_state
    values = {
      arn = ""
      id  = ""
    }
  }

  expect_failures = [
    aws_s3_bucket.terraform_state,
  ]
}

run "state_bucket_versioning_is_enabled" {
  command = plan

  module {
    source = "./modules/state_bootstrap"
  }

  assert {
    condition     = aws_s3_bucket_versioning.terraform_state.bucket == var.state_bucket_id
    error_message = "El versionado debe asociarse al bucket de estado referenciado por var.state_bucket_id."
  }

  assert {
    condition     = aws_s3_bucket_versioning.terraform_state.versioning_configuration[0].status == "Enabled"
    error_message = "El bucket de estado debe planificarse con versionado Enabled."
  }
}

run "missing_state_bucket_reference_is_rejected" {
  command = plan

  module {
    source = "./modules/state_bootstrap"
  }

  variables {
    state_bucket_id = ""
  }

  expect_failures = [
    var.state_bucket_id,
  ]
}

run "versioning_update_failure_is_reported" {
  command = apply

  module {
    source = "./modules/state_bootstrap"
  }

  # Se simula una respuesta del proveedor que no confirma la actualización de
  # versionado (equivalente a un AccessDenied). La poscondición debe reportar
  # el bucket afectado y evitar que la ejecución declare el estado versionado.
  override_resource {
    target = aws_s3_bucket_versioning.terraform_state
    values = {
      id = ""
    }
  }

  expect_failures = [
    aws_s3_bucket_versioning.terraform_state,
  ]
}

// === ARCHIVO: tests/acceptance/f2.tftest.hcl ===
mock_provider "aws" {
  mock_resource "aws_vpc" {
    defaults = {
      id = "vpc-0mockednotifications"
    }
  }

  mock_resource "aws_subnet" {
    defaults = {
      id = "subnet-0mocked"
    }
  }

  mock_data "aws_vpc" {
    defaults = {
      id         = "vpc-0mockednotifications"
      cidr_block = "10.20.0.0/16"
    }
  }

  mock_data "aws_subnet" {
    defaults = {
      id = "subnet-0mocked"
    }
  }
}

mock_provider "aws" {
  alias = "vpc_creation_failure"

  mock_resource "aws_vpc" {
    defaults = {
      id = ""
    }
  }
}

mock_provider "aws" {
  alias = "subnet_zone_failure"

  mock_resource "aws_subnet" {
    defaults = {
      id = ""
    }
  }
}

variables {
  vpc_cidr = "10.20.0.0/16"
  vpc_id   = "vpc-0notifications"

  tags = {
    Environment = "test"
    Owner       = "platform"
    Service     = "notifications"
  }

  subnet_definitions = {
    private_a = {
      cidr_block        = "10.20.10.0/24"
      availability_zone = "us-east-1a"
      tier              = "private"
    }
  }
}

run "vpc_uses_requested_network_contract" {
  command = plan

  module {
    source = "../../modules/network"
  }

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.20.0.0/16"
    error_message = "La VPC debe planificarse con el CIDR solicitado para el servicio de notificaciones."
  }

  assert {
    condition     = aws_vpc.notifications.instance_tenancy == "default"
    error_message = "La VPC debe usar tenancy default para que el contrato de red sea reproducible y sin costo adicional."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_support && aws_vpc.notifications.enable_dns_hostnames
    error_message = "La VPC debe habilitar resolución DNS y nombres DNS para las cargas del servicio."
  }

  assert {
    condition     = aws_vpc.notifications.tags["Environment"] == "test" && aws_vpc.notifications.tags["Owner"] == "platform" && aws_vpc.notifications.tags["Service"] == "notifications"
    error_message = "La VPC debe conservar las etiquetas de ambiente, propietario y servicio solicitadas."
  }
}

run "invalid_vpc_cidr_is_rejected" {
  command = plan

  module {
    source = "../../modules/network"
  }

  variables {
    vpc_cidr = "10.20.0.0/33"
  }

  expect_failures = [aws_vpc.notifications]
}

run "undersized_vpc_is_rejected" {
  command = plan

  module {
    source = "../../modules/network"
  }

  variables {
    vpc_cidr = "10.20.0.0/28"

    subnet_definitions = {
      private_a = {
        cidr_block        = "10.20.0.0/29"
        availability_zone = "us-east-1a"
        tier              = "private"
      }
    }
  }

  expect_failures = [aws_vpc.notifications]
}

run "vpc_creation_failure_is_propagated" {
  command = apply

  module {
    source = "../../modules/network"
  }

  providers = {
    aws = aws.vpc_creation_failure
  }

  expect_failures = [aws_vpc.notifications]
}

run "public_and_private_subnets_follow_tier_contract" {
  command = plan

  module {
    source = "../../modules/network"
  }

  variables {
    subnet_definitions = {
      public_a = {
        cidr_block        = "10.20.1.0/24"
        availability_zone = "us-east-1a"
        tier              = "public"
      }
      public_b = {
        cidr_block        = "10.20.2.0/24"
        availability_zone = "us-east-1b"
        tier              = "public"
      }
      private_a = {
        cidr_block        = "10.20.10.0/24"
        availability_zone = "us-east-1a"
        tier              = "private"
      }
      private_b = {
        cidr_block        = "10.20.11.0/24"
        availability_zone = "us-east-1b"
        tier              = "private"
      }
    }
  }

  assert {
    condition     = length(aws_subnet.tiered) == 4
    error_message = "El módulo debe planificar exactamente las cuatro subredes públicas y privadas definidas."
  }

  assert {
    condition     = alltrue([for subnet in values(aws_subnet.tiered) : subnet.vpc_id == "vpc-0notifications"])
    error_message = "Todas las subredes deben asociarse al identificador de VPC inyectado."
  }

  assert {
    condition = (
      aws_subnet.tiered["public_a"].cidr_block == "10.20.1.0/24" &&
      aws_subnet.tiered["public_b"].cidr_block == "10.20.2.0/24" &&
      aws_subnet.tiered["private_a"].cidr_block == "10.20.10.0/24" &&
      aws_subnet.tiered["private_b"].cidr_block == "10.20.11.0/24"
    )
    error_message = "Cada instancia de for_each debe conservar el CIDR de su definición."
  }

  assert {
    condition = (
      aws_subnet.tiered["public_a"].availability_zone == "us-east-1a" &&
      aws_subnet.tiered["public_b"].availability_zone == "us-east-1b" &&
      aws_subnet.tiered["private_a"].availability_zone == "us-east-1a" &&
      aws_subnet.tiered["private_b"].availability_zone == "us-east-1b"
    )
    error_message = "Las subredes deben distribuirse en las zonas de disponibilidad solicitadas."
  }

  assert {
    condition = (
      aws_subnet.tiered["public_a"].map_public_ip_on_launch &&
      aws_subnet.tiered["public_b"].map_public_ip_on_launch &&
      !aws_subnet.tiered["private_a"].map_public_ip_on_launch &&
      !aws_subnet.tiered["private_b"].map_public_ip_on_launch
    )
    error_message = "Solo las subredes del nivel público pueden asignar IP pública automáticamente."
  }
}

run "overlapping_subnet_cidrs_are_rejected" {
  command = plan

  module {
    source = "../../modules/network"
  }

  variables {
    subnet_definitions = {
      public_a = {
        cidr_block        = "10.20.1.0/24"
        availability_zone = "us-east-1a"
        tier              = "public"
      }
      private_a = {
        cidr_block        = "10.20.1.128/25"
        availability_zone = "us-east-1a"
        tier              = "private"
      }
    }
  }

  expect_failures = [aws_subnet.tiered]
}

run "subnet_outside_vpc_cidr_is_rejected" {
  command = plan

  module {
    source = "../../modules/network"
  }

  variables {
    subnet_definitions = {
      private_a = {
        cidr_block        = "10.30.0.0/24"
        availability_zone = "us-east-1a"
        tier              = "private"
      }
    }
  }

  expect_failures = [aws_subnet.tiered]
}

run "unknown_availability_zone_is_reported" {
  command = apply

  module {
    source = "../../modules/network"
  }

  providers = {
    aws = aws.subnet_zone_failure
  }

  variables {
    subnet_definitions = {
      public_a = {
        cidr_block        = "10.20.1.0/24"
        availability_zone = "us-east-1-invalid"
        tier              = "public"
      }
      private_a = {
        cidr_block        = "10.20.10.0/24"
        availability_zone = "us-east-1a"
        tier              = "private"
      }
    }
  }

  expect_failures = [aws_subnet.tiered]
}

// === ARCHIVO: tests/acceptance/f3.tftest.hcl ===
mock_provider "aws" {
  mock_resource "aws_instance" {
    defaults = {
      id  = "i-0123456789abcdef0"
      arn = "arn:aws:ec2:us-east-1:123456789012:instance/i-0123456789abcdef0"
    }
  }

  mock_resource "aws_security_group" {
    defaults = {
      id = "sg-0123456789abcdef0"
    }
  }

  mock_data "aws_ssm_parameter" {
    defaults = {
      value = "ami-0123456789abcdef0"
    }
  }
}

variables {
  environment            = "dev"
  service_name           = "notifications"
  vpc_id                 = "vpc-0123456789abcdef0"
  vpc_cidr               = "10.0.0.0/16"
  private_subnet_cidr    = "10.0.2.0/24"
  ami_id                 = "ami-0123456789abcdef0"
  instance_type          = "t3.micro"
  private_subnet_id      = "subnet-0123456789abcdef0"
  vpc_security_group_ids = ["sg-0123456789abcdef0"]
  tags = {
    Environment = "dev"
    Owner       = "platform"
    Service     = "notifications"
  }
}

run "instance_uses_private_hardened_network_configuration" {
  command = plan

  module {
    source = "../../modules/compute"
  }

  assert {
    condition     = aws_instance.notifications.ami == "ami-0123456789abcdef0"
    error_message = "La instancia debe usar la AMI inyectada y validada para el servicio."
  }

  assert {
    condition     = aws_instance.notifications.instance_type == "t3.micro"
    error_message = "La instancia debe conservar el tipo aprobado recibido como entrada."
  }

  assert {
    condition     = aws_instance.notifications.subnet_id == "subnet-0123456789abcdef0"
    error_message = "La instancia debe planificarse exactamente en la subred privada indicada."
  }

  assert {
    condition     = aws_instance.notifications.associate_public_ip_address == false
    error_message = "La instancia del servicio no puede recibir una dirección IP pública."
  }

  assert {
    condition     = contains(aws_instance.notifications.vpc_security_group_ids, "sg-0123456789abcdef0")
    error_message = "La instancia debe incluir los grupos de seguridad inyectados para el servicio."
  }

  assert {
    condition     = contains(aws_instance.notifications.vpc_security_group_ids, aws_security_group.notifications.id)
    error_message = "La instancia debe incluir el grupo de seguridad administrado por el módulo."
  }

  assert {
    condition     = aws_instance.notifications.metadata_options[0].http_tokens == "required"
    error_message = "IMDSv2 debe ser obligatorio mediante http_tokens = required."
  }

  assert {
    condition     = aws_instance.notifications.root_block_device[0].encrypted == true
    error_message = "El volumen raíz debe estar cifrado."
  }

  assert {
    condition     = aws_instance.notifications.tags["Service"] == "notifications"
    error_message = "La instancia debe conservar las etiquetas del servicio."
  }
}

run "invalid_ami_is_rejected" {
  command = plan

  module {
    source = "../../modules/compute"
  }

  variables {
    ami_id = ""
  }

  expect_failures = [
    aws_instance.notifications
  ]
}

run "unapproved_instance_type_is_rejected" {
  command = plan

  module {
    source = "../../modules/compute"
  }

  variables {
    instance_type = "m5.large"
  }

  expect_failures = [
    aws_instance.notifications
  ]
}

run "missing_private_subnet_is_rejected" {
  command = plan

  module {
    source = "../../modules/compute"
  }

  variables {
    private_subnet_id = ""
  }

  expect_failures = [
    aws_instance.notifications
  ]
}

run "capacity_failure_does_not_trigger_public_fallback" {
  command = apply

  module {
    source = "../../modules/compute"
  }

  # Se simula una respuesta de EC2 sin identificador de instancia para ejercitar
  # la propagación del fallo sin crear infraestructura ni invocar a AWS.
  override_resource {
    target = aws_instance.notifications
    values = {
      id = ""
    }
  }

  expect_failures = [
    aws_instance.notifications
  ]
}

// === ARCHIVO: modules/compute/security_group.tf ===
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

// === ARCHIVO: modules/compute/outputs.tf ===
# Estos valores permiten verificar el aprovisionamiento y componer los
# recursos dependientes sin reconstruir identificadores fuera del modulo.

output "instance_id" {
  description = "Identificador de la instancia EC2 que ejecuta el servicio de notificaciones."
  value       = aws_instance.notifications.id
}

output "instance_private_ip" {
  description = "Direccion IP privada asignada a la instancia dentro de la subred de computo."
  value       = aws_instance.notifications.private_ip
}

output "security_group_id" {
  description = "Identificador del security group creado para controlar el trafico de la instancia."
  value       = aws_security_group.notifications.id
}

output "instance_security_group_ids" {
  description = "Security groups efectivamente asociados a la instancia, incluidos los proporcionados externamente al modulo."
  value       = sort(tolist(aws_instance.notifications.vpc_security_group_ids))
}

// === ARCHIVO: modules/compute/iam.tf ===
locals {
  # El perfil concede únicamente la capacidad de administración administrada por
  # SSM. No se crean llaves, contraseñas ni reglas de acceso SSH para la instancia.
  ssm_iam_path          = "/notifications/compute/"
  ssm_iam_name_prefix   = "notifications-ec2-ssm-"
  ssm_iam_policy_name   = "AmazonSSMManagedInstanceCore"
  ssm_iam_common_tags = {
    Service     = "notifications"
    Component   = "compute"
    ManagedBy   = "terraform"
    Environment = terraform.workspace
  }
}

data "aws_partition" "ssm_iam_partition" {}

data "aws_iam_policy_document" "ec2_ssm_assume_role" {
  statement {
    sid     = "AllowEc2ToAssumeRole"
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "ec2_ssm" {
  name_prefix          = local.ssm_iam_name_prefix
  path                 = local.ssm_iam_path
  description          = "Rol de ejecución de EC2 para administrar el servicio de notificaciones mediante AWS Systems Manager."
  assume_role_policy   = data.aws_iam_policy_document.ec2_ssm_assume_role.json
  max_session_duration = 3600

  tags = merge(local.ssm_iam_common_tags, {
    Name = "notifications-ec2-ssm"
  })
}

resource "aws_iam_role_policy_attachment" "ec2_ssm_core" {
  role       = aws_iam_role.ec2_ssm.name
  policy_arn = "arn:${data.aws_partition.ssm_iam_partition.partition}:iam::aws:policy/${local.ssm_iam_policy_name}"
}

resource "aws_iam_instance_profile" "ec2_ssm" {
  name_prefix = local.ssm_iam_name_prefix
  path        = local.ssm_iam_path
  role        = aws_iam_role.ec2_ssm.name

  tags = merge(local.ssm_iam_common_tags, {
    Name = "notifications-ec2-ssm-profile"
  })

  lifecycle {
    create_before_destroy = true
  }
}

// === ARCHIVO: modules/compute/ami_data.tf ===
locals {
  # Parámetro público mantenido por Amazon para Amazon Linux 2023, kernel
  # predeterminado y arquitectura x86_64. La AMI explícita del módulo tiene
  # precedencia en instance.tf; este valor actúa como alternativa controlada.
  al2023_ami_parameter_name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

data "aws_ssm_parameter" "al2023" {
  name            = local.al2023_ami_parameter_name
  with_decryption = false

  lifecycle {
    postcondition {
      condition     = can(regex("^ami-[0-9a-f]{8}([0-9a-f]{9})?$", nonsensitive(self.value)))
      error_message = "El parámetro público de Amazon Linux 2023 no contiene un identificador de AMI válido para x86_64."
    }
  }
}

locals {
  al2023_ami_id = nonsensitive(data.aws_ssm_parameter.al2023.value)

  al2023_ami_metadata = {
    id               = local.al2023_ami_id
    architecture     = "x86_64"
    operating_system = "Amazon Linux 2023"
    source_parameter = local.al2023_ami_parameter_name
  }
}

// === ARCHIVO: modules/state_bootstrap/variables.tf ===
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

// === ARCHIVO: modules/network/variables.tf ===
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

// === ARCHIVO: modules/compute/variables.tf ===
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

// === ARCHIVO: variables.tf ===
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


// === ARCHIVO: environments/dev/terraform.tfvars ===
# Valores no sensibles del ambiente de desarrollo. Las credenciales se resuelven
# mediante la cadena estándar de AWS y nunca se almacenan en este archivo.

region     = "us-east-1"
aws_region = "us-east-1"

environment  = "dev"
owner        = "platform-team"
service_name = "notifications"
project_name = "notifications"
name_prefix  = "notifications-dev"

state_bucket_name           = "pragma-notifications-dev-terraform-state"
remote_state_bucket_name    = "pragma-notifications-dev-terraform-state"
state_bucket                = "pragma-notifications-dev-terraform-state"
state_bucket_region         = "us-east-1"
state_lock_table_name       = "pragma-notifications-dev-terraform-locks"
remote_state_lock_table_name = "pragma-notifications-dev-terraform-locks"
lock_table_name             = "pragma-notifications-dev-terraform-locks"
state_bucket_force_destroy  = false

vpc_cidr       = "10.20.0.0/16"
vpc_cidr_block = "10.20.0.0/16"

availability_zones   = ["us-east-1a", "us-east-1b"]
public_subnet_cidrs  = ["10.20.1.0/24", "10.20.2.0/24"]
private_subnet_cidrs = ["10.20.11.0/24", "10.20.12.0/24"]
public_subnets       = ["10.20.1.0/24", "10.20.2.0/24"]
private_subnets      = ["10.20.11.0/24", "10.20.12.0/24"]

subnets = {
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

enable_nat_gateway = true
single_nat_gateway = true
nat_gateway_count  = 1

# Una AMI null delega la selección en la fuente de datos del módulo de cómputo,
# evitando identificadores dependientes de una región o cuenta concreta.
ami_id        = null
instance_type = "t3.micro"

service_port          = 8080
app_port              = 8080
allowed_ingress_cidrs = ["10.20.0.0/16"]
allowed_cidr_blocks   = ["10.20.0.0/16"]
ingress_cidr_blocks   = ["10.20.0.0/16"]

root_volume_size                   = 20
root_volume_size_gb                = 20
volume_size                        = 20
root_volume_type                   = "gp3"
volume_type                        = "gp3"
root_volume_encrypted              = true
root_volume_delete_on_termination  = true
root_volume_iops                   = 3000
root_volume_throughput             = 125

associate_public_ip_address = false
enable_detailed_monitoring  = true

tags = {
  Project    = "notifications"
  ManagedBy  = "Terraform"
  CostCenter = "platform"
}

common_tags = {
  Project    = "notifications"
  ManagedBy  = "Terraform"
  CostCenter = "platform"
}

// === ARCHIVO: main.tf ===
# Composición raíz del servicio de notificaciones.
# Orquesta los módulos por ciclo de vida: estado remoto, red y cómputo.
# La configuración por ambiente llega desde environments/<ambiente>/terraform.tfvars.

locals {
  common_tags = merge(
    var.common_tags,
    {
      Environment = var.environment
      Owner       = var.owner
      Service     = var.service_name
      Project     = var.project_name
      ManagedBy   = "terraform"
    }
  )
}

module "state_bootstrap" {
  source = "./modules/state_bootstrap"

  bucket_name        = var.state_bucket_name
  bucket_region      = var.state_bucket_region
  lock_table_name    = var.state_lock_table_name
  existing_bucket_id = null
  versioning_status  = "Enabled"
  tags               = local.common_tags
}

module "network" {
  source = "./modules/network"

  vpc_cidr            = var.vpc_cidr
  existing_vpc_id     = var.vpc_id
  subnets             = var.subnets
  enable_nat          = var.enable_nat_gateway
  nat_subnet_key      = null
  tags                = local.common_tags
}

module "compute" {
  source = "./modules/compute"

  ami_id                = var.ami_id
  instance_type         = var.instance_type
  private_subnet_id     = try(module.network.private_subnet_id, null)
  security_group_ids    = []
  vpc_id                = try(module.network.vpc_id, null)
  vpc_cidr              = module.network.vpc_cidr
  service_port          = var.service_port
  allowed_cidr_blocks   = var.allowed_cidr_blocks
  root_volume_size      = var.root_volume_size
  tags                  = local.common_tags
}
```
