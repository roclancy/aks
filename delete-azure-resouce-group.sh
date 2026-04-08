
echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Deleting the azure AKS cluster and temp local files"
echo " "
echo " -----------------------------------------------------------"
echo " "



# this will delete all resouces created by deleting the resource group created

rm cilium-enterprise-values.yaml
rm cilium-dns-proxy-ha-values.yaml

az group delete --name ${RESOURCEGROUP} --yes --no-wait

