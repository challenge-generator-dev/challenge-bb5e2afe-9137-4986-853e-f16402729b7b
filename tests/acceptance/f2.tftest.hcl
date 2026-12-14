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