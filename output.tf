# output "central1_subnet_name" {
#   value = data.google_compute_subnetwork.central1.name
# }

# output "central1_subnet_name" {
#   value = google_compute_subnetwork.default_subnetwork.name
# }

output "central1_subnet_name" {
  value = length(google_compute_subnetwork.default_subnetwork) > 0 ? google_compute_subnetwork.default_subnetwork[0].name : null
}