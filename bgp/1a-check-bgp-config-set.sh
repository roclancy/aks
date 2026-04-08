
# Check to see if the bgp flag is set in cilium config

echo " "
echo " "
echo " ----------------------------------------------------"
echo " ----------------------------------------------------"
echo " "
echo " Check to see if the bgp flag is set in cilium config "
echo " bgp should be set to :true - if not the bgp will fail "
echo " "
echo " ----------------------------------------------------"
echo " ----------------------------------------------------"
echo " "

cilium config view | grep -i bgp


