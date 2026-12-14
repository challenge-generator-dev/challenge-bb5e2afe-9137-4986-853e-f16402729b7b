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