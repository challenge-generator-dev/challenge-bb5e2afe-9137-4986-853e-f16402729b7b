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