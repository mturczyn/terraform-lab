If infrastructure already exists, then it needs to be imported into your Terraform state with `terraform import`, example: 
```
terraform import 'azurerm_resource_group.terraform-lab-rg' '/subscriptions/<SUBSCRIPTION_ID>/resourceGroups/<RESOURCE_GROUP_NAME>'
```
