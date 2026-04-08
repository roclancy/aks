

echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Enabling hubble port fowarding "
echo " "
echo " -----------------------------------------------------------"
echo " "

kubectl port-forward -n kube-system svc/hubble-timescape 4245:443 &