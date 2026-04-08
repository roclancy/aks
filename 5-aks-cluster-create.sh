echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Now creating the AKS Cluster and nodes "
echo " "
echo " -----------------------------------------------------------"
echo " "

# Create the Microsoft AKS cluster WITHOUT kube-proxy:

#export RESOURCEGROUP="cilium-wed"
#export CLUSTERNAME="aks-cluster"
#export LOCATION="uksouth"

# Setup Azure resources
az group create \
  --name $RESOURCEGROUP \
  --location $LOCATION

az aks create -l $LOCATION \
  --resource-group $RESOURCEGROUP \
  --name $CLUSTERNAME \
  --kube-proxy-config kube-proxy.json \
  --network-plugin none \
  --kubernetes-version 1.34.1 \
  --node-count 2 \
  --generate-ssh-keys \
  --enable-oidc-issuer \
  --enable-workload-identity

az aks nodepool add \
  --resource-group $RESOURCEGROUP \
  --cluster-name $CLUSTERNAME \
  --name nodepool \
  --node-vm-size standard_a2_v2 \
  --node-count 2


# this command will check avaliable of aks versions for a region
# az aks get-versions --location westeurope --output table