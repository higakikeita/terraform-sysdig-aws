module "agentless_scanning" {
  source                   = "sysdiglabs/secure/aws//modules/agentless-scanning"
  version                  = "~> 3.0"
  regions                  = ["us-east-1", "ap-northeast-1"]
  sysdig_secure_account_id = module.onboarding.sysdig_secure_account_id
}

resource "sysdig_secure_cloud_auth_account_feature" "agentless_scanning" {
  account_id = module.onboarding.sysdig_secure_account_id
  type       = "FEATURE_SECURE_AGENTLESS_SCANNING"
  enabled    = true

  components = [
    module.agentless_scanning.scanning_role_component_id,
    module.agentless_scanning.crypto_key_component_id
  ]

  flags = {
    SCANNING_HOST_CONTAINER_ENABLED = "true"
    SCANNING_MALWARE_ENABLED        = "false"
  }

  lifecycle {
    ignore_changes = [flags]
  }

  depends_on = [module.agentless_scanning]
}
