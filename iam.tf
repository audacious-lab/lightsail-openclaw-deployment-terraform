# SSM Role
resource "aws_iam_role" "ssm_role" {
  name = "${var.app_name}-${var.environment}-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ssm.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ssm_attach" {
  role       = aws_iam_role.ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# IAM User for Lightsail instance (Cost Explorer read-only)
resource "aws_iam_user" "lightsail" {
  name = "${var.app_name}-${var.environment}-lightsail"
}

resource "aws_iam_user_policy" "lightsail_ce" {
  name = "cost-explorer-read"
  user = aws_iam_user.lightsail.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["ce:Get*", "ce:Describe*", "ce:List*"]
      Resource = "*"
    }]
  })
}

resource "aws_iam_access_key" "lightsail" {
  user = aws_iam_user.lightsail.name
}

locals {
  aws_credentials_b64 = base64encode(<<-EOT
    [default]
    aws_access_key_id = ${aws_iam_access_key.lightsail.id}
    aws_secret_access_key = ${aws_iam_access_key.lightsail.secret}
    region = ${var.region}
  EOT
  )
}
