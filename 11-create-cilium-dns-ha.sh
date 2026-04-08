
echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Installing Cilium DNS HA & Verify status installed correctly "
echo " "
echo " -----------------------------------------------------------"
echo " "


cat > cilium-dns-proxy-ha-values.yaml <<EOF
enableCriticalPriorityClass: true
metrics:
  serviceMonitor:
    enabled: true
EOF

helm upgrade -i cilium-dnsproxy isovalent/cilium-dnsproxy --version $DNS_VERSION -n kube-system -f cilium-dns-proxy-ha-values.yaml


kubectl rollout status -n kube-system ds/cilium-dnsproxy --watch

