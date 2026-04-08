
# Doc Link - https://docs.isovalent.com/v25.11/ink/install/aks.html#create-a-cluster
# create a JSON configuration file with the desired settings:
# The enabled denotes whether or not to deploy the kube-proxy DaemonSet.


cat > kube-proxy.json <<EOF
{
  "enabled": false,
  "mode": "IPVS",
  "ipvsConfig": {
      "scheduler": "LeastConnection",
      "TCPTimeoutSeconds": 900,
      "TCPFINTimeoutSeconds": 120,
      "UDPTimeoutSeconds": 300
  }
}
EOF