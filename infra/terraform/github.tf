provider "github" {
  owner = var.github_owner
}

resource "github_repository" "nakama" {
  name        = var.github_repo
  description = "Nakama Game Server — Cloud-Native DevSecOps, IaC (OpenTofu/kind), GitOps & Observability Portfolio"
  visibility  = "public"

  has_issues      = true
  has_projects    = false
  has_wiki        = false
  has_discussions = false

  topics = [
    "nakama",
    "devops",
    "devsecops",
    "kubernetes",
    "opentofu",
    "terraform",
    "docker",
    "github-actions"
  ]

  lifecycle {
    prevent_destroy = true
  }
}
