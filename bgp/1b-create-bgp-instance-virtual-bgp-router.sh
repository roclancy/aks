
# doc link - https://docs.isovalent.com/configuration-guide/networking/bgp/advertise-routes-over-bgp.html#configure-bgp-instances

cat > bgp-virtual-router-instance.yaml <<EOF
apiVersion: isovalent.com/v1
kind: IsovalentBGPClusterConfig
metadata:
  name: bgp-instances-virtual-router
spec:
# the label below is used to assign the bgp router to a specific node or all nodes with "nil" or not specifying a selector at all 
  nodeSelector:
    matchLabels: 
      env: prod
  bgpInstances:
  - name: "instance-65001"
    localASN: 65001
    peers:
    - name: "peer-65001-tor1"
      peerASN: 65001
      peerAddress: fd00:10:0:0::1
# The name below is used to MATCH to a BGP peer you will create using CRD IsovalentBGPPeerConfig - bgp peer config
      peerConfigRef:
        name: "bgp-peer-1"
EOF

kubectl apply -f bgp-virtual-router-instance.yaml
