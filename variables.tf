variable "subscription_id" {
  description = "Azure subscription to deploy into."
  type        = string
}

variable "aks_admin_group_object_id" {
  type        = string
  description = "Entra group that gets cluster admin on AKS."
}
