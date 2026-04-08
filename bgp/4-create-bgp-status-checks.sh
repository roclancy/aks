# Doc link https://docs.isovalent.com/configuration-guide/networking/bgp/advertise-routes-over-bgp.html#verify-bgp-peering-and-advertisements

# ------------------------------------
echo " "
echo " " 
echo " ----------------------------------------------------------------------------------------------- "
echo " ----------------------------------------------------------------------------------------------- "
echo " Now showing the nodes used for bgp - bgp nodes "
echo " " 
echo " ----------------------------------------------------------------------------------------------- "
echo " ----------------------------------------------------------------------------------------------- "
# shows nodes used for BGP
kubectl get isovalentbgpnodeconfigs

# ------------------------------------
# creates a variable for each node which is used in the next command
i=1
for n in $(kubectl get isovalentbgpnodeconfigs -o jsonpath='{.items[*].metadata.name}'); do
  export BGP_NODE_$i=$n
  ((i++))
done

# ------------------------------------
# now I will save to a file called bgp-node-config.txt all the bgp config for each BGP node we have 
echo " "
echo " " 
echo " ----------------------------------------------------------------------------------------------- "
echo " ----------------------------------------------------------------------------------------------- "
echo " creating a file to contain all bgp nodes and there bgp config - review the file bgp-node-config.txt"
echo " " 
echo " ----------------------------------------------------------------------------------------------- "
echo " ----------------------------------------------------------------------------------------------- "
kubectl get isovalentbgpnodeconfigs -o name |
while read -r cfg; do
  echo "=============================="
  echo "Describing $cfg"
  kubectl describe "$cfg"
done > bgp-node-config.txt


# ------------------------------------
echo " "
echo " " 
echo " ----------------------------------------------------------------------------------------------- "
echo " ----------------------------------------------------------------------------------------------- "
echo " Now showing the bgp peers using cilium bgp peer command"
echo " " 
echo " ----------------------------------------------------------------------------------------------- "
echo " ----------------------------------------------------------------------------------------------- "
# shows bgp peers 
cilium bgp peers

# ------------------------------------
echo " "
echo " " 
echo " ----------------------------------------------------------------------------------------------- "
echo " ----------------------------------------------------------------------------------------------- "
echo " Now showing the routes advertised with the cilium bgp routes advertised command"
echo " " 
echo " ----------------------------------------------------------------------------------------------- "
echo " ----------------------------------------------------------------------------------------------- "

# shows detailed routes advertised
cilium bgp routes advertised ipv4 unicast


