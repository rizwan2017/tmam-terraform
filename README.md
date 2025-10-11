# tmam-terraform
This repository is used for Tmam interview assessment 

### Terraform prerequisites

- **Note**: These prerequisites set up the tenant GCP projects. I’ve kept them manual to keep this repo focused and avoid adding extra complexity and decisions into Terraform.


- **Projects**: Create two GCP projects and attach billing (example: `tanent1`, `tanent2`).
- **APIs**: Enable `compute.googleapis.com`, `iam.googleapis.com`, and if using CMEK, `cloudkms.googleapis.com` in both projects.
- **Terraform service account**: In `tanent1`, create `terraform@tanent1.iam.gserviceaccount.com` and generate a JSON key for CI.
- **IAM in tanent1 (on the project)**: Grant to that SA: `roles/viewer`, `roles/compute.admin`, `roles/compute.networkAdmin`, `roles/compute.securityAdmin`, `roles/cloudkms.admin`.
- **Cross-project IAM in tanent2 (on the project)**: Grant the same roles to the principal `serviceAccount:terraform@tanent1.iam.gserviceaccount.com`.
- **Service Account User on default compute SA**: In each project, grant `roles/iam.serviceAccountUser` on `${PROJECT_NUMBER}-compute@developer.gserviceaccount.com` to the Terraform SA.

- **Remote state bucket**: In project `xxx`, create GCS bucket (example: `xxx-gcp-tf-state`) with Uniform access and Object versioning. Grant the Terraform SA `Storage Object Admin` and `Storage Legacy Bucket Reader` on the bucket.

- **Repo config**:
  - Check `tmam-terraform/backend.tf` points to the bucket and prefix.
  - Set project IDs in `tmam-terraform/variables.tf`
  
- **GitHub Actions secrets**: Add `TENANT1_SA_KEY` (full JSON of the Terraform SA) and `REPO_TOKEN` (token used by checkout).

After the above:

```bash

Create a pull request to review the plan and merge the pull reqesust to apply the changes. 

```

- **Optional (recommended for many projects): Org/Folder-level IAM**: If you manage many projects, grant the Terraform SA the required roles at a Folder (preferred) or Organization level so it can manage all descendant projects. Use least privilege and, where possible, scope to a Folder that contains only the target projects. Consider conditional IAM or custom roles if you need finer control.