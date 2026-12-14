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