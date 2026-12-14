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