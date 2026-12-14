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