param([string]$State = "entra-test")

$PROJECT_ID = "90309375"            # your Project ID
$GL = "https://gitlab.com/api/v4/projects/$PROJECT_ID/terraform/state/$State"

$env:TF_HTTP_ADDRESS        = $GL
$env:TF_HTTP_LOCK_ADDRESS   = "$GL/lock"
$env:TF_HTTP_UNLOCK_ADDRESS = "$GL/lock"
$env:TF_HTTP_LOCK_METHOD    = "POST"
$env:TF_HTTP_UNLOCK_METHOD  = "DELETE"
$env:TF_HTTP_RETRY_WAIT_MIN = "5"
$env:TF_HTTP_USERNAME       = "CloudkNowledge"

Write-Host "Terraform state -> GitLab: $State"