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