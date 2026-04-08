# doc link https://docs.isovalent.com/configuration-guide/networking/bgp/advertise-routes-over-bgp.html#configure-bgp-advertisements


cat > bgp-advert-1.yaml <<EOF
apiVersion: isovalent.com/v1
kind: IsovalentBGPAdvertisement
metadata:
  name: bgp-peer-1-adverts
  labels:
# the label below must match the advert label from the bgp-peer created - my config is advertise: "bgp-advert-1"
    advertise: bgp-advert-1
spec:
  advertisements:
    - advertisementType: "PodCIDR"
    - advertisementType: "Service"
      service:
        addresses:
          - LoadBalancerIP
      selector:
        matchExpressions:
          - { key: bgp, operator: In, values: [ advertise ] }
EOF

kubectl apply -f bgp-advert-1.yaml
