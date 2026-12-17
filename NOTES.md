# `terraform import`

If infrastructure already exists, then it needs to be imported into your Terraform state with `terraform import`, example: 

```
terraform import 'azurerm_resource_group.terraform-lab-rg' '/subscriptions/<SUBSCRIPTION_ID>/resourceGroups/<RESOURCE_GROUP_NAME>'
```
# Basic commands

```
terraform init                              // Download providers, initialize backend
terraform fmt                               // Auto-format configuration files
terraform apply                             // Create or update infrastructure
terraform apply -var "variable_name=value"  // Create or update infrastructure overridng variables
terraform plan                              // Preview changes without applying
terraform validate                          // Check configuration syntax validity
terraform show                              // Display current state details
terraform destroy                           // Destroys resources managed by Terraform
terraform state list                        // List tracked resources in state
terraform state mv                          // Rename or move state entries
terraform state rm                          // Stop tracking resource (keeps it)
terraform state show                        // Show one resource's attributes
terraform state pull                        // Print raw state to stdout
terraform state push                        // Overwrite remote state with file
terraform state replace-provider            // Swap provider in state
terraform state *                           // other state operations
```

# Renaming variables representing resources

When the variable name representing resource changes:
```
// previously
// resource "azurerm_resource_group" "terraform-lab-rg" {
resource "azurerm_resource_group" "terraform_lab_rg" {
  name     = "terraform-lab-rg"
  location = "Poland Central"
}
```

Then we need to also use `terraform state mv` command, like below, to update correctly TF state:
```
terraform state mv azurerm_resource_group.terraform-lab-rg azurerm_resource_group.terraform_lab_rg
```