resource "azurerm_role_definition" "blob_upload_only" {
  name        = "Storage Blob Upload Only - ${title(var.environment)} UKS"
  scope       = azurerm_resource_group.deploy_resource_group.id
  description = "Write-only blob upload access scoped to assigned containers."

  permissions {
    actions = []
    data_actions = [
      "Microsoft.Storage/storageAccounts/blobServices/containers/blobs/add/action",
    ]
    not_actions      = []
    not_data_actions = []
  }

  assignable_scopes = [
    azurerm_resource_group.deploy_resource_group.id,
  ]
}
