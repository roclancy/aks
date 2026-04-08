
echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Checking Cilium installed  "
echo " Nodes should show in Ready STATUS and Pods Running "
echo " "
echo " -----------------------------------------------------------"
echo " "

kubectl get ds -n kube-system cilium

kubectl get pods -n kube-system -l k8s-app=cilium

kubectl get nodes