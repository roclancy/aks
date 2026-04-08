
# add the isovalent Helm charts
echo " "
echo " ---------------------------------------------------"
echo " "
echo " Adding & updating the Isovalent Helm Repo "
echo " "
echo " ---------------------------------------------------"
echo " "


helm repo add isovalent https://helm.isovalent.com

helm repo update isovalent

echo " "
echo " ---------------------------------------------------"
echo " "
echo " Show all the Isovalent Helm Charts installed "
echo " "
echo " ---------------------------------------------------"
echo " "

helm search repo isovalent