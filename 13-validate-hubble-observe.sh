# 

echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Confirm Hubble is running and can see traffic flows "
echo " "
echo " the flows will be shown below"
echo " "
echo " -----------------------------------------------------------"
echo " "


kubectl exec -n kube-system ds/cilium -- hubble observe

