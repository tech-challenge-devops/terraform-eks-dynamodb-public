# terraform-eks-dynamodb

Módulo Terraform que cria a tabela **Amazon DynamoDB** onde o `analytics-service`
do ToggleMaster grava os eventos de avaliação lidos do SQS.

Consumido pelo [`terraform-eks-infra`](https://github.com/tech-challenge-devops/terraform-eks-infra-public).

## Uso

```hcl
module "dynamodb" {
  source = "git::https://github.com/tech-challenge-devops/terraform-eks-dynamodb-public.git?ref=v1.0.0"

  table_name = "togglemaster-dev-analytics"
  tags       = local.common_tags
}
```

O `analytics-service` grava itens com `event_id` (String) como chave, além de
`user_id`, `flag_name`, `result` e `timestamp`. O nome da tabela é livre: ele
vai na variável `AWS_DYNAMODB_TABLE` do serviço.

## Variáveis

| Nome | Padrão | Descrição |
| --- | --- | --- |
| `table_name` | `ToggleMasterAnalytics` | Nome da tabela |
| `hash_key` | `event_id` | Partition key (String) |
| `billing_mode` | `PAY_PER_REQUEST` | Sob demanda ou `PROVISIONED` |
| `read_capacity` / `write_capacity` | `1` | Só com `PROVISIONED` |
| `point_in_time_recovery` | `false` | Backup contínuo |
| `deletion_protection` | `false` | Bloqueia exclusão |
| `tags` | `{}` | Tags |

## Outputs

| Nome | Descrição |
| --- | --- |
| `table_name` | Valor de `AWS_DYNAMODB_TABLE` |
| `table_arn` | ARN para as políticas IAM |

## Ver os dados

```bash
aws dynamodb scan --table-name <table_name> --max-items 10
```

## Tags e custos

Todo recurso que aceita tag recebe, além das tags de `var.tags`:

| Tag | Valor neste módulo |
| --- | --- |
| `Module` | `terraform-eks-dynamodb` (de qual repositório o recurso vem) |
| `Component` | `nosql` (agrupa o custo por tipo de componente) |
| `Name` | o nome da tabela (`table_name`) |

`Project`, `Environment`, `Application` e `CostCenter` vêm de `var.tags`:
o `terraform-eks-infra` passa as mesmas tags a todos os módulos. No Cost
Explorer, ative essas tags em *Billing → Cost allocation tags* e filtre ou
agrupe por elas (as tags demoram até 24 horas para aparecer).
