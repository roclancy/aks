
echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Now enabling Port Forward for the Hubble UI"
echo " Point browser to : http://localhost:12000 "
echo " "
echo " -----------------------------------------------------------"
echo " "

sleep 60

kubectl port-forward -n kube-system svc/hubble-timescape 12000:8080 &