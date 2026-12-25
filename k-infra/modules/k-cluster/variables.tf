variable "name" {
  description = "Name of the cluster"
  type        = string
}

variable "worker_zones" {
  description = "One worker node for each zone"
  type        = list(string)
  default     = ["a", "b", "c"]
}

variable "api_server_ip_address" {
  description = "Api server ip address"
  type        = string
}

variable "port_mappings" {
  description = "Port on this machine => NodePort in the cluster"
  type        = map(number)
  default     = {}
}
