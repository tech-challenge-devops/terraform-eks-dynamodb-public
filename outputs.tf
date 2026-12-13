output "table_name" {
  description = "Nome da tabela (AWS_DYNAMODB_TABLE)"
  value       = aws_dynamodb_table.this.name
}

output "table_arn" {
  description = "ARN da tabela, usado nas permissões IAM"
  value       = aws_dynamodb_table.this.arn
}
