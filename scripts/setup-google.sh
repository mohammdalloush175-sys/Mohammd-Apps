#!/usr/bin/env bash
# Run once as the project administrator in Google Cloud Shell.
# Creates a dedicated identity. No downloaded keys or live deployment.
set -euo pipefail
project=kanasta-7ecdf
number=1051429833844
pool=portal-gh-1515624710
account=portal-gh-deploy
email="$account@$project.iam.gserviceaccount.com"
repo=mohammdalloush175-sys/Mohammd-Apps
condition="assertion.repository_id=='1515624710' && assertion.repository_owner_id=='242168775' && assertion.ref=='refs/heads/main' && assertion.workflow_ref=='$repo/.github/workflows/hosting.yml@refs/heads/main' && assertion.event_name in ['push','workflow_dispatch']"
if [[ $(gcloud projects describe "$project" --format='value(projectNumber)') != "$number" ]]; then
  echo "Project mismatch or missing access. Stopping." >&2
  exit 1
fi
gcloud services enable iam.googleapis.com iamcredentials.googleapis.com sts.googleapis.com firebasehosting.googleapis.com --project="$project"
# Create fresh identities only. Never grant access to a pre-existing pool or account.
gcloud iam workload-identity-pools create "$pool" --project="$project" --location=global --display-name="Mohammd Apps GitHub"
gcloud iam workload-identity-pools providers create-oidc github --project="$project" --location=global \
  --workload-identity-pool="$pool" --issuer-uri=https://token.actions.githubusercontent.com \
  --attribute-mapping='google.subject=assertion.sub,attribute.repository_id=assertion.repository_id' \
  --attribute-condition="$condition"
gcloud iam service-accounts create "$account" --project="$project" --display-name="Mohammd Apps Hosting deploy"
retry_iam() {
  local delay
  for delay in 0 5 10 20 30; do
    sleep "$delay"
    if "$@"; then return 0; fi
  done
  return 1
}
retry_iam gcloud iam service-accounts add-iam-policy-binding "$email" --project="$project" \
  --member="principalSet://iam.googleapis.com/projects/$number/locations/global/workloadIdentityPools/$pool/attribute.repository_id/1515624710" \
  --role=roles/iam.workloadIdentityUser --condition=None --format=none
# Hosting permissions apply to both sites in this project.
retry_iam gcloud projects add-iam-policy-binding "$project" \
  --member="serviceAccount:$email" --role=roles/firebasehosting.admin --condition=None --format=none
echo "READY FOR PREVIEW - no site was deployed"
