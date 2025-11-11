#!/bin/bash
echo "Do you want to detect your network automatically ? Y/N "
read DETECT
if [ $DETECT = "Y" ] || [ $DETECT = "y" ]
then
  CR_IP=$(hostname -I | awk '{print $1}')
  SUBNET=$(echo "$CR_IP" | cut -d. -f1-3)
else
  echo "Enter Subnet: "
  read SUBNET
fi

echo "Do you want to save result in nmap.txt? "
read ANS
if [ $ANS = "y" ] || [ $ANS = "Y" ]
then
echo "Result: ">nmap.txt
sudo nmap -sS --stats-every 2s "$SUBNET" >>nmap.txt

else
sudo nmap -sS --stats-every 2s "$SUBNET"&
fi