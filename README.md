# Aprovisionamiento de infraestructura con Terraform para el servicio de notificaciones

El objetivo es aprovisionar la red y el computo del servicio de notificaciones utilizando Terraform en AWS. El servicio de notificaciones requiere una red VPC con subredes públicas y privadas, y una instancia EC2 para el computo. La infraestructura debe ser versionada y desplegada de manera idónea.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo con Terraform |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Stack

- **Lenguaje:** HCL
- **Framework:** AWS Provider ~> 5.0
- **Version:** Terraform >= 1.5

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y ejecutar el comando de verificación antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y ejecuta `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/state_bootstrap init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/state_bootstrap validate` en la raíz del repositorio.
- Si el comando falla, revisa el mensaje: puede deberse a bloques de práctica (`TODO(reto)`) todavía vacíos; el resto del repositorio no debería romperlo.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** Ejecuta `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/state_bootstrap init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/state_bootstrap validate`; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar código.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración inicial de Terraform

**Objetivo:** Configurar el entorno de Terraform para trabajar con AWS.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Configura Terraform para autenticarse con AWS.
- Define las variables necesarias para la configuración de la VPC y la instancia EC2.

**Entregable:** Configuración de Terraform lista para ser ejecutada.

<details>
<summary>Pistas de conocimiento</summary>

- Recuerda revisar la documentación de AWS para los servicios que utilizarás.

</details>

### Fase 2: Definición de la VPC y subredes

**Objetivo:** Definir la red VPC con subredes públicas y privadas.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Crea una VPC con un CIDR block adecuado.
- Define subredes públicas y privadas dentro de la VPC.
- Configura las tablas de rutas y los gateways necesarios.

**Entregable:** Definición de la VPC y subredes en el archivo de Terraform.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa la documentación de AWS para asegurarte de que la configuración de la VPC y las subredes es correcta.

</details>

### Fase 3: Aprovisionamiento de la instancia EC2

**Objetivo:** Aprovisionar una instancia EC2 dentro de la VPC.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Implementa el aprovisionamiento como el recurso aws_instance.notifications en el componente app, sin pasos manuales ni scripts externos.
- Usa la subred privada y los grupos de seguridad como entradas, y verifica en la prueba de aceptación la exposición de red, IMDSv2, cifrado y errores de EC2.

**Entregable:** Recurso aws_instance.notifications declarado en HCL y evidencia de su prueba con el proveedor AWS simulado.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa la documentación de AWS para asegurarte de que la configuración de la instancia EC2 es correcta.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y cómo se utiliza para aprovisionar infraestructura en AWS?
- **paraQueSirve**: ¿Para qué sirve versionar la infraestructura con Terraform?
- **comoSeUsa**: ¿Cómo se usa Terraform para definir y aprovisionar una VPC y una instancia EC2 en AWS?
- **queDecisionesImplica**: ¿Qué decisiones implica el aprovisionamiento de infraestructura con Terraform en AWS?

## Criterios de Evaluacion

- Configuración inicial de Terraform para AWS.
- Definición de la VPC y subredes.
- Aprovisionamiento de la instancia EC2 dentro de la VPC.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración inicial de Terraform | parametrización y protección del estado remoto | `modules/state_bootstrap/state_bucket.tf:aws_s3_bucket.terraform_state` | La configuración fija required_version, utiliza el proveedor AWS y no contiene credenciales estáticas; la validación y el plan funcionan con variables válidas.; El estado remoto queda representado por un bucket dedicado y versionado; los nombres inválidos o los fallos de AWS detienen la ejecución con un error identificable. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f1 — Configuración inicial de Terraform | versionado del estado y validación de referencias | `modules/state_bootstrap/state_versioning.tf:aws_s3_bucket_versioning.terraform_state` | La configuración fija required_version, utiliza el proveedor AWS y no contiene credenciales estáticas; la validación y el plan funcionan con variables válidas.; El estado remoto queda representado por un bucket dedicado y versionado; los nombres inválidos o los fallos de AWS detienen la ejecución con un error identificable. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Definición de la VPC y subredes | diseño de red y validación de CIDR | `modules/network/vpc.tf:aws_vpc.notifications` | Un plan con entradas válidas produce una VPC y el conjunto esperado de subredes públicas y privadas en las zonas de disponibilidad indicadas.; Las subredes privadas no asignan IP pública y toda combinación de CIDR inválida, solapada o externa a la VPC se rechaza sin crear subredes. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la VPC y subredes | modelado de subredes con for_each y segmentación por nivel | `modules/network/subnets.tf:aws_subnet.tiered` | Un plan con entradas válidas produce una VPC y el conjunto esperado de subredes públicas y privadas en las zonas de disponibilidad indicadas.; Las subredes privadas no asignan IP pública y toda combinación de CIDR inválida, solapada o externa a la VPC se rechaza sin crear subredes. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Aprovisionamiento de la instancia EC2 | configuración segura de cómputo y propagación de errores | `modules/compute/instance.tf:aws_instance.notifications` | El plan produce una única instancia EC2 asociada a la subred privada, sin IP pública, con IMDSv2 obligatorio y volumen raíz cifrado.; Las entradas inválidas y los errores de capacidad o del proveedor fallan de forma explícita y nunca reubican la instancia en una subred pública. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Verificacion

Ejecuta este comando; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar codigo:

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/state_bootstrap init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/state_bootstrap validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
