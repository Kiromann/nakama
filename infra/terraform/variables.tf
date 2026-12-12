variable "cluster_name" {
  description = "Nama klaster Kubernetes lokal menggunakan kind"
  type        = string
  default     = "nakama-portfolio"
}

variable "environments" {
  description = "Daftar namespace environment yang dikelola di dalam klaster"
  type        = list(string)
  default     = ["staging", "prod"]
}

variable "github_owner" {
  description = "Username atau organisasi pemilik repositori GitHub"
  type        = string
  default     = "Kiromann"
}

variable "github_repo" {
  description = "Nama repositori GitHub yang dikelola"
  type        = string
  default     = "nakama"
}
