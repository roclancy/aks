

# Doc Link - https://docs.isovalent.com/v25.11/timescape/integrated-timescape/index.html

# edit cilium-enterprise-values.yaml file - ADD extra below
# ALL THIS CONFIG IS ALREADY IN THE FILE FOR DEFAULT INSTALLATION WITH AZURE

Cat > cilium-enterprise-values.yaml <<EOF
(...)
enterprise:
  featureGate:
    approved:
      - HubbleTimescape


#. this is already in default config 
hubble:
  enabled: true
  tls:
    enabled: true
  timescape:
    enabled: true
(...)
EOF
