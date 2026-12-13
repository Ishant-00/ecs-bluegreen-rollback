variable "region" {
  default = "ap-southeast-2"
}
variable "project" {
  default = "uc13"
}
variable "owner" {
  type = string
}
variable "alert_email" {
  type = string
}
variable "github_repo" {
  type = string
}
variable "branch" {
  default = "main"
}
variable "app_port" {
  default = 3000
}
variable "container_name" {
  default = "app"
}
variable "allowed_cidr" {
  default = "0.0.0.0/0"
}
