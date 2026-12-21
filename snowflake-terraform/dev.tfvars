# database
db_name = "DEMO_DEV_DB"

# warehouse
elt_wh_name = "ELT_DEMO_DEV_WH"
bi_wh_name  = "BI_DEMO_DEV_WH"

# schema
db_schema_name = ["ACQ", "INT", "TGT", "TRF"]

# roles
elt_role_name    = "ELT_DEMO_DEV_ROLE"
elt_db_role_name = "ELT_DEMO_DEV_ROLE"

bi_role_name    = "BI_DEMO_DEV_ROLE"
bi_db_role_name = "BI_DEMO_DEV_ROLE"

# cost controls: credits per month across both warehouses
resource_monitor_name        = "DEMO_DEV_MONITOR"
monthly_credit_quota         = 20
monitor_notify_users         = [] # e.g. ["JANE_DOE"], users need a verified email
statement_timeout_in_seconds = 3600

# BI can read these schemas only
bi_read_schemas = ["TGT"]

# service users: add each tool's PUBLIC key (one line, no BEGIN/END lines) once the tool is connected
elt_user_name = "SVC_ELT_DEV"
bi_user_name  = "SVC_BI_DEV"
# elt_user_public_key = "<ELT tool's public key>"
# bi_user_public_key  = "<BI tool's public key>"

# network policy for the service users: leave empty to allow any IP
network_policy_name = "DEMO_DEV_SERVICE_USERS_POLICY"
allowed_ip_list     = [] # e.g. ["203.0.113.0/24"]

# ingestion from Azure (optional)
enable_ingestion         = false
storage_integration_name = "DEMO_DEV_AZURE_LANDING_INT"
azure_tenant_id          = "00000000-0000-0000-0000-000000000000"
landing_url              = "azure://<storageaccount>.blob.core.windows.net/<container>/dev/"
