resource "azurerm_role_assignment" "storage_account_role_assignment" {
  scope                = var.storage_account_id
  role_definition_name = local.vm_role_assignment_role
  principal_id         = data.azurerm_virtual_machine.vault_vm_data.identity[0].principal_id

  depends_on = [resource.azurerm_virtual_machine.primary_vault_vm]
}

# The Vault image downloads the license and recovery key with the VM identity, which needs blob data access.
# Scoped to the container only, so it adds read access to those files and nothing else.
resource "azurerm_role_assignment" "storage_container_blob_reader" {
  scope                = "${var.storage_account_id}/blobServices/default/containers/${var.container_name}"
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = data.azurerm_virtual_machine.vault_vm_data.identity[0].principal_id

  depends_on = [resource.azurerm_virtual_machine.primary_vault_vm]
}
