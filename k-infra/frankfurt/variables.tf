variable "name" {
  type = string
}

variable "api_server_ip_address" {
  type = string
}

variable "worker_zones" {
  type    = list(string)
  default = []
}

variable "port_mappings" {
  description = "Port on this machine => NodePort in the cluster"
  type        = map(number)
  default     = {}
}
