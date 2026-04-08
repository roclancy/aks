

echo " "
echo " -----------------------------------------------------------"
echo " "
echo " Creating the cilium-enterprise-values.yaml file "
echo " This is used by the cilium Helm chart during installation "
echo " "
echo " -----------------------------------------------------------"
echo " "

#export CLUSTER_NAME="aks-cluster"
export CLUSTER_ID=0
export EXTERNAL_KUBE_APISERVER_HOST=${K8S_API_ENDPOINT}

cat > cilium-enterprise-values.yaml <<EOF
# Enable/disable debug logging
debug:
  enabled: false
  # -- Configure verbosity levels for debug logging
  # This option is used to enable debug messages for operations related to such
  # sub-system such as (e.g. kvstore, envoy, datapath or policy), and flow is
  # for enabling debug messages emitted per request, message and connection.
  #
  # Applicable values:
  # - flow
  # - kvstore
  # - envoy
  # - datapath
  # - policy
  verbose: ~

# Use AKS BYOCNI
aksbyocni:
  enabled: true

# Configure unique cluster name & ID
cluster:
  name: ${CLUSTERNAME}
  id: ${CLUSTER_ID}

# Configure IPAM/PodCIDR
# Cilium default CIDR per node is /24. (= max. 254 Pods per Node, -1 IP for Cilium's routing and -1 for Cilium's internal health endpoint)
# CGN range is 100.64.0.0/10 (100.64.0.0 to 100.127.255.255)
# /18 per cluster = 64 nodes per cluster = 256 clusters with unique Pod CIDR ranges
# Keep in mind, you can easily assign further Pod CIDR ranges to existing clusters! Alternatively, re-use the same Pod CIDR range for all clusters, in case it's 100% clear you never "Cilium Mesh" specific clusters.
ipam:
  operator:
    clusterPoolIPv4PodCIDRList:
    - "100.64.0.0/18"
    clusterPoolIPv4MaskSize: 24

# BPF / KubeProxyReplacement
kubeProxyReplacement: "true"
k8sServiceHost: ${EXTERNAL_KUBE_APISERVER_HOST}
k8sServicePort: 443
bpf:
  masquerade: true

# Configure TLS configuration in the agent.
tls:
  ca:
    certValidityDuration: 3650 # 10 years

# Enable Cilium Hubble to gain visibility
hubble:
  enabled: true
  metrics:
    enableOpenMetrics: true
    enabled:
    # https://docs.cilium.io/en/stable/observability/metrics/#hubble-exported-metrics
    - dns:labelsContext=source_namespace,destination_namespace
    - drop:labelsContext=source_namespace,destination_namespace
    - tcp:labelsContext=source_namespace,destination_namespace
    - port-distribution:labelsContext=source_namespace,destination_namespace
    - icmp:labelsContext=source_namespace,destination_namespace;sourceContext=workload-name|reserved-identity;destinationContext=workload-name|reserved-identity
    - flow:sourceContext=workload-name|reserved-identity;destinationContext=workload-name|reserved-identity;labelsContext=source_namespace,destination_namespace
    - "httpV2:exemplars=true;labelsContext=source_ip,source_namespace,source_workload,destination_ip,destination_namespace,destination_workload,traffic_direction;sourceContext=workload-name|reserved-identity;destinationContext=workload-name|reserved-identity"
    - "policy:sourceContext=app|workload-name|pod|reserved-identity;destinationContext=app|workload-name|pod|dns|reserved-identity;labelsContext=source_namespace,destination_namespace"
    - flow_export
    serviceMonitor:
      enabled: true
  tls:
    enabled: true
    auto:
      enabled: true
      method: cronJob
      certValidityDuration: 1095 # 3 years
  relay:
    enabled: true
    priorityClassName: system-cluster-critical
    tls:
      server:
        enabled: true
    prometheus:
      enabled: true
      serviceMonitor:
        enabled: true
  timescape:
    enabled: true

# Enable Cilium Operator metrics
operator:
  priorityClassName: system-cluster-critical
  prometheus:
    enabled: true
    serviceMonitor:
      enabled: true

# Enable Cilium Agent metrics
prometheus:
  enabled: true
  serviceMonitor:
    enabled: true

# Set Cilium Agent priority class
priorityClassName: system-node-critical

# Configure Cilium Envoy options.
envoy:
  priorityClassName: system-node-critical
  prometheus:
    enabled: true
    serviceMonitor:
      enabled: true

# Enable Cilium agent's support for Cilium DNS Proxy HA
extraConfig:
  external-dns-proxy: "true"
enterprise:
  featureGate:
    approved:
    - DNSProxyHA
    - HubbleTimescape
EOF

