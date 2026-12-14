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