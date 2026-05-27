## Third-party integration credentials, vaulted in Secrets Manager.
##
## These are intentionally generic. The API reads them at runtime, so to wire
## in a new SaaS integration you just add fields here and to variables.tf.
##
## Values default to "" so terraform plan works without secrets configured.
## Override real values in terraform.tfvars (gitignored).

resource "aws_secretsmanager_secret" "oauth_integration" {
  name        = "${var.environment}/${var.project_name}/integrations/oauth-${random_id.secret_suffix.hex}"
  description = "OAuth credentials for upstream API integration"
}

resource "aws_secretsmanager_secret_version" "oauth_integration" {
  secret_id = aws_secretsmanager_secret.oauth_integration.id
  secret_string = jsonencode({
    username         = var.oauth_username
    password         = var.oauth_password
    subscription_key = var.oauth_subscription_key
    tenant_id        = var.oauth_tenant_id
    client_id        = var.oauth_client_id
    client_secret    = var.oauth_client_secret
  })
}

resource "aws_secretsmanager_secret" "thirdparty_api" {
  name        = "${var.environment}/${var.project_name}/integrations/thirdparty-${random_id.secret_suffix.hex}"
  description = "Access token + project config for third-party SaaS API"
}

resource "aws_secretsmanager_secret_version" "thirdparty_api" {
  secret_id = aws_secretsmanager_secret.thirdparty_api.id
  secret_string = jsonencode({
    access_token = var.thirdparty_access_token
    vault        = var.thirdparty_vault
    project      = var.thirdparty_project
    url          = var.thirdparty_url
  })
}
