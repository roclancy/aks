
# check your region limits 
az vm list-usage --location ${RESOURCEGROUP} --output table > limits.txt

# see whats in your resource group

az resource list --resource-group ${RESOURCEGROUP} --output table