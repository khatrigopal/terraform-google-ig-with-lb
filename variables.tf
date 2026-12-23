variable "ssh_user" {
  description = "Linux SSH User"
  type        = string
}
variable "machine_type" {
  description = "Machine type for Instance Group"
  type        = string
  default     = "e2-micro"
}
variable "min_replicas" {
  description = "Minimum Instance for IG"
  type        = number
}
variable "max_replicas" {
  description = "Maximum Instance for IG"
  type        = number
}
variable "cpu_target" {
  description = "Average CPU utilization for Autoscaling"
  type        = number
  default     = 0.50
}

variable "name" {
  description = "Name of the resource"
  type        = string
}


variable "firewall" {
  default = {
    ssh  = "22",
    http = "80"
  }
}

# variable "region" {
#   description = "Region for resources"
#   type        = string
#   default     = "us-central1"
# }

# variable "subnet_cidr" {
#   description = "CIDR range for GCP Subnet"
#   type        = string
# }

# variable "instance_tags" {
#   description = "Tags for VM instances"
#   type        = list(string)
# }

# variable "db_version" {
#   description = "PostgreSQL database version"
#   type        = string
# }

# variable "db_tier" {
#   description = "Cloud SQL instance machine tier"
#   type        = string
# }

# variable "db_name" {
#   description = "Cloud SQL database name"
#   type        = string
# }

# variable "db_username" {
#   description = "Cloud SQL PostgreSQL username"
#   type        = string
# }

# variable "db_backup_enabled" {
#   description = "Enable or disable Cloud SQL automatic backups"
#   type        = bool
#   default     = false
# }

# variable "db_disk_size" {
#   description = "Cloud SQL disk size in GB"
#   type        = number
#   default     = 10
# }


variable "database_version" {
  default = "POSTGRES_16"
}
variable "ENVIRONMENT" {
  default = "DEV"
}
variable "database_tier" {
  default = "db-f1-micro"
}
variable "database_name" {
  default = "demo_db"
}
variable "database_user" {
  default = "dbuser"
}

variable "firewall_target_tags" {
  default = [
    "ig-instance"
  ]
}
variable "firewall_source_range" {
  default = [
    "0.0.0.0/0"
  ]
}

variable "health_check_healthy_threshold" {
  default = 2
}
variable "health_check_unhealthy_threshold" {
  default = 3
}


variable "named_port" {
  default = {
    name = "http"
    port = 80
  }
}

variable "ig_template_tags" {
  default = [
    "training",
    "capg",
    "trainer-kul"
  ]
}
variable "ig_template_disk_size" {
  default = 10
}

variable "region" {
  default = "us-central1"
}


variable "ip_cidr_range" {
  default = "10.10.10.0/24"
}

variable "network_id" {
  default = null
}
variable "required" {
  default = {
    network    = true
    subnetwork = true
  }
}


variable "network_name" {
  default = null
}

variable "required" {
  default = {
    network      = true
    subnetwork   = true
    loadbalancer = true
  }
}