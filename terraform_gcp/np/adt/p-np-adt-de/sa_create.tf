// ############################################################
//    Execution SA for Soundboard Cloud Run App (ADT)
// ############################################################

resource "google_service_account" "soundboard_runner_adt" {
  depends_on   = [google_project_service.iam_api_adt]
  project      = var.project_id
  account_id   = "sa-soundboard-runner-adt"
  display_name = "Soundboard App Cloud Run Runner (ADT)"
}

// ############################################################
//    Service Account for External GHA Image Pusher (ADT)
// ############################################################

resource "google_service_account" "github_ar_pusher_adt" {
  depends_on   = [google_project_service.iam_api_adt]
  project      = var.project_id
  account_id   = "sa-gha-ar-pusher-adt"
  display_name = "GitHub Actions Artifact Registry Pusher (ADT)"
}

// ############################################################
//    Service Account & Key for Finance Tracker Google Sheets (ADT)
// ############################################################

resource "google_service_account" "finance_tracker_sheets_adt" {
  depends_on   = [google_project_service.iam_api_adt]
  project      = var.project_id
  account_id   = "sa-finance-tracker-adt"
  display_name = "Finance Tracker Google Sheets Bot (ADT)"
  description  = "Service account used by finance_tracker GitHub Actions to update the My List Google Sheet."
}

resource "google_service_account_key" "finance_tracker_sheets_key_adt" {
  service_account_id = google_service_account.finance_tracker_sheets_adt.name
}