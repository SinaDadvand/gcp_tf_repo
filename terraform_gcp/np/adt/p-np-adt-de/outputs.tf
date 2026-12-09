// ############################################################
//    Outputs for p-np-adt-de
// ############################################################

output "finance_tracker_sa_email" {
  description = "Service account email to share as Editor on the My List Google Sheet"
  value       = google_service_account.finance_tracker_sheets_adt.email
}

output "finance_tracker_sa_key_json" {
  description = "Decoded JSON credentials for the Finance Tracker service account (retrieve via terraform output -raw)"
  value       = base64decode(google_service_account_key.finance_tracker_sheets_key_adt.private_key)
  sensitive   = true
}
