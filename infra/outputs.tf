output "report_url" {
  description = "URL of the report web page"
  value       = "http://localhost:${var.report_port}"
}

output "student_id_last4" {
  description = "Last four digits of the student ID"
  value       = var.student_id_last4
}
