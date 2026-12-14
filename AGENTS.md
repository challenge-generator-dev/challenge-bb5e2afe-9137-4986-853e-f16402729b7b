# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Aprovisionamiento de infraestructura con Terraform para el servicio de notificaciones**.

| | |
|---|---|
| Tema | Infraestructura como codigo con Terraform |
| Nivel | advanced-l2 |
| Chapter | DevSecOps |
| Especialidad | DevSecOps |
| Stack | HCL / AWS Provider ~> 5.0 |
| Patron arquitectonico | Módulos por ciclo de vida para estado, red y cómputo, composición en la raíz y configuración por ambiente con tfvars |
| Tiempo estimado | 8 horas |

## Receta del stack

Esqueleto obligatorio:

- `azure-pipelines.yml o .github/workflows/*.yml con stages reales`
- `Dockerfile multi-stage`
- `.dockerignore`
- `main.tf, variables.tf y outputs.tf de Terraform en la raiz del proyecto`
- `environments/{env}/terraform.tfvars`
- `scripts/ con los scripts de build y healthcheck`
- `sonar-project.properties`

Trampas conocidas:

- `required_version` de Terraform va como RANGO (`>= 1.5`), nunca exacto: pineado, el proyecto no corre con otra version instalada.
- Los providers tambien con restriccion flexible (`~> 5.0`).
- El Dockerfile multi-stage necesita que la etapa final copie el artefacto de la etapa de build, no el codigo fuente.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/state_bootstrap init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/state_bootstrap validate` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/state_bootstrap init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/state_bootstrap validate` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuración inicial de Terraform**: Configuración de Terraform lista para ser ejecutada.
- **Fase 2 — Definición de la VPC y subredes**: Definición de la VPC y subredes en el archivo de Terraform.
- **Fase 3 — Aprovisionamiento de la instancia EC2**: Recurso aws_instance.notifications declarado en HCL y evidencia de su prueba con el proveedor AWS simulado.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `modules/state_bootstrap/state_bucket.tf` — La pieza p1 (fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/state_bootstrap/state_versioning.tf` — La pieza p2 (fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/vpc.tf` — La pieza p3 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/subnets.tf` — La pieza p4 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/compute/instance.tf` — La pieza p5 (fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración inicial de Terraform | parametrización y protección del estado remoto | `modules/state_bootstrap/state_bucket.tf:aws_s3_bucket.terraform_state` | La configuración fija required_version, utiliza el proveedor AWS y no contiene credenciales estáticas; la validación y el plan funcionan con variables válidas.; El estado remoto queda representado por un bucket dedicado y versionado; los nombres inválidos o los fallos de AWS detienen la ejecución con un error identificable. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f1 — Configuración inicial de Terraform | versionado del estado y validación de referencias | `modules/state_bootstrap/state_versioning.tf:aws_s3_bucket_versioning.terraform_state` | La configuración fija required_version, utiliza el proveedor AWS y no contiene credenciales estáticas; la validación y el plan funcionan con variables válidas.; El estado remoto queda representado por un bucket dedicado y versionado; los nombres inválidos o los fallos de AWS detienen la ejecución con un error identificable. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Definición de la VPC y subredes | diseño de red y validación de CIDR | `modules/network/vpc.tf:aws_vpc.notifications` | Un plan con entradas válidas produce una VPC y el conjunto esperado de subredes públicas y privadas en las zonas de disponibilidad indicadas.; Las subredes privadas no asignan IP pública y toda combinación de CIDR inválida, solapada o externa a la VPC se rechaza sin crear subredes. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Definición de la VPC y subredes | modelado de subredes con for_each y segmentación por nivel | `modules/network/subnets.tf:aws_subnet.tiered` | Un plan con entradas válidas produce una VPC y el conjunto esperado de subredes públicas y privadas en las zonas de disponibilidad indicadas.; Las subredes privadas no asignan IP pública y toda combinación de CIDR inválida, solapada o externa a la VPC se rechaza sin crear subredes. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Aprovisionamiento de la instancia EC2 | configuración segura de cómputo y propagación de errores | `modules/compute/instance.tf:aws_instance.notifications` | El plan produce una única instancia EC2 asociada a la subred privada, sin IP pública, con IMDSv2 obligatorio y volumen raíz cifrado.; Las entradas inválidas y los errores de capacidad o del proveedor fallan de forma explícita y nunca reubican la instancia en una subred pública. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### 1. Archivos que la arquitectura declara (2 de 22)

La propuesta arquitectonica del reto los lista y no llegaron al repo. Crealos con implementacion real, respetando la capa en la que viven:

- [ ] `outputs.tf`
- [ ] `backend.tf`

### Presentes (22)

- `versions.tf`
- `providers.tf`
- `modules/state_bootstrap/outputs.tf`
- `modules/network/outputs.tf`
- `modules/state_bootstrap/state_bucket.tf`
- `modules/state_bootstrap/state_versioning.tf`
- `modules/network/vpc.tf`
- `modules/network/subnets.tf`
- `modules/compute/instance.tf`
- `tests/acceptance/f1.tftest.hcl`
- `tests/acceptance/f2.tftest.hcl`
- `tests/acceptance/f3.tftest.hcl`
- `modules/compute/security_group.tf`
- `modules/compute/outputs.tf`
- `modules/compute/iam.tf`
- `modules/compute/ami_data.tf`
- `modules/state_bootstrap/variables.tf`
- `modules/network/variables.tf`
- `modules/compute/variables.tf`
- `variables.tf`
- `environments/dev/terraform.tfvars`
- `main.tf`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `modules/state_bootstrap` (presente)
- `modules/network` (presente)
- `modules/compute` (presente)
- `environments/dev` (presente)
- `.` (ausente)

## Verificacion

```bash
terraform init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform -chdir=modules/state_bootstrap init -backend=false && terraform validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate && terraform -chdir=modules/state_bootstrap validate
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **Módulos por ciclo de vida para estado, red y cómputo, composición en la raíz y configuración por ambiente con tfvars**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform (corrida e2e c2-3)
- Mision: Versionar la infraestructura del servicio de notificaciones

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
