
# Register the KubeProxyConfigurationPreview feature flag
# doc link - https://docs.isovalent.com/v25.11/ink/install/aks.html#register-the-kubeproxyconfigurationpreview-feature-flag

echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Registering the KubeProxyConfigurationPreview feature flag "
echo " "
echo " this takes a few minutes for the status to show Registered "
echo " "
echo " -----------------------------------------------------------"
echo " "

az feature register --namespace "Microsoft.ContainerService" --name "KubeProxyConfigurationPreview"

echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Now we verify its registered "
echo " "
echo " -----------------------------------------------------------"
echo " "

az feature show --namespace "Microsoft.ContainerService" --name "KubeProxyConfigurationPreview"


echo " "
echo " -----------------------------------------------------------"
echo " "
echo " After its registered we now have to propagate it  "
echo " "
echo " -----------------------------------------------------------"
echo " "

az provider register --namespace Microsoft.ContainerService