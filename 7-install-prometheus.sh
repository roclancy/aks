
echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Now installing Prometheus CRD's  "
echo " "
echo " -----------------------------------------------------------"
echo " "

kubectl apply -f https://github.com/prometheus-operator/prometheus-operator/releases/latest/download/stripped-down-crds.yaml
