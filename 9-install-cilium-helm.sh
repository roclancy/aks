

echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Installing cilium with Helm charts "
echo " "
echo " -----------------------------------------------------------"
echo " "


helm install cilium isovalent/cilium --version $CILIUM_VERSION \
  --namespace kube-system -f cilium-enterprise-values.yaml