# doc link https://docs.isovalent.com/configuration-guide/networking/bgp/advertise-routes-over-bgp.html#configure-bgp-peers

cat > bgp-peer.yaml <<EOF
apiVersion: isovalent.com/v1
kind: IsovalentBGPPeerConfig
metadata:
# The name below must match the name created in the BGP instance (virtual bgp router) using CRD IsovalentBGPClusterConfig
# this is the field to match the name below to peerConfigRef:
  name: bgp-peer-1
spec:
  timers:
    connectRetryTimeSeconds: 5
    holdTimeSeconds: 9
    keepAliveTimeSeconds: 3
  families:
    - afi: ipv4
      safi: unicast
      advertisements:
        matchLabels:
          advertise: "bgp-advert-1"
EOF

kubectl apply -f bgp-peer.yaml
