variable "deployement_replica" {
  type = number
  default = 2
  validation {
  condition = var.deployement_replica >= 0 && floor(var.deployement_replica) == var.deployement_replica 
  error_message = "Hee Kollege nur positive Integer" 
}
}
