
# Check to make sure you have the az-cli installed 

echo " "
echo " ---------------------------------------------------"
echo " "
echo " check to make sure you have the az-cli installed"
echo " "
echo " ---------------------------------------------------"
echo " "

az --version

echo " "
echo " ---------------------------------------------------"
echo " "
echo " check to make sure you have the extention aks-preview "
echo " "
echo " ---------------------------------------------------"
echo " "

az extension show --name aks-preview

#command to add extention if you don't have it - its hashed out below
# az extension add --name aks-preview
# az extension update --name aks-preview


# login to azure with the cli

echo " "
echo " ---------------------------------------------------"
echo " "
echo " Login to Azure - this will launch a browers to authenticate to Azure "
echo " "
echo " ---------------------------------------------------"
echo " "

az login

# show the account details after login

echo " "
echo " ---------------------------------------------------"
echo " "
echo " We now check and show your azure account details "
echo " "
echo " ---------------------------------------------------"
echo " "

az account show

# printf "\n" | az account show





