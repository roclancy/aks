
echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Adding the AKS context to the ./kube config file "
echo " below will show all k8s contexts in your ./kube config file"
echo " "
echo " -----------------------------------------------------------"
echo " "


# Adding AKS cluster context to the ./kube config file

az aks get-credentials --resource-group $RESOURCEGROUP --name $CLUSTERNAME

Kubectl config get-contexts


echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Now checking all the nodes created  "
echo " They are all not in NotReady status as we need to install cilium CNI"
echo " "
echo " -----------------------------------------------------------"
echo " "

kubectl get nodes

echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Creating an env variable for the Kubernetes API Server endpoint  "
echo " we need this later ENV = K8S_API_ENDPOINT "
echo " The end point API address is shown below "
echo " "
echo " -----------------------------------------------------------"
echo " "

export K8S_API_ENDPOINT=$(kubectl config view -o jsonpath="{.clusters[?(@.name==\"$CLUSTERNAME\")].cluster.server}"| sed -e 's~^[^:]*://~~' -e 's~:.*~~')

#export EXTERNAL_KUBE_APISERVER_HOST11=$(kubectl config view --minify -o jsonpath='{.clusters[?(@.name==\"$CLUSTERNAME\")].cluster.server}' | sed -e 's~^[^:]*://~~' -e 's~:.*~~')

echo $K8S_API_ENDPOINT