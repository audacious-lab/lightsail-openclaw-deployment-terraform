locals {
  bootstrap_script = templatefile("${path.module}/startup/bootstrap.sh", {
    ssm_activation_id   = aws_ssm_activation.lightsail_ssm.id
    ssm_activation_code = aws_ssm_activation.lightsail_ssm.activation_code
    region              = var.region
    creds_b64           = local.aws_credentials_b64
    nodejs_version      = var.nodejs_version
    go_version          = var.go_version
  })
}

resource "aws_lightsail_instance" "main" {
  name              = "${var.app_name}-${var.environment}-lightsail"
  availability_zone = var.availability_zone
  blueprint_id      = var.blueprint_id
  bundle_id         = var.bundle_id
  user_data         = local.bootstrap_script

  depends_on = [aws_iam_access_key.lightsail]

  lifecycle {
    ignore_changes = [user_data]
  }
}

resource "aws_lightsail_instance_public_ports" "main" {
  instance_name = aws_lightsail_instance.main.name

  port_info {
    protocol  = "tcp"
    from_port = 443
    to_port   = 443
  }
}
