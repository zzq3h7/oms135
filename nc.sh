#!/bin/bash

export OMS_HOSTNAME=slappazu1045.merf.azure.amsterdam.nl

echo "Enterprise Manager Upload Http Port=4889"
nc -zv $OMS_HOSTNAME 4889
echo
echo
echo "OHS Http SSL Port=9851"
nc -zv $OMS_HOSTNAME 9851
echo
echo
echo "Managed Server Http Port=7203"
nc -zv $OMS_HOSTNAME 7203
echo
echo
echo "Oracle Management Agent Port=3872"
nc -zv $OMS_HOSTNAME 3872
echo
echo
echo "Enterprise Manager Central Console Http Port=7788"
nc -zv $OMS_HOSTNAME 7788
echo
echo
echo "Node Manager Http SSL Port=7403"
nc -zv $OMS_HOSTNAME 7403
echo
echo
echo "OHS Http Port=9788"
nc -zv $OMS_HOSTNAME 9788
echo
echo
echo "Admin Server Http SSL Port=7102"
nc -zv $OMS_HOSTNAME 7102
echo
echo
echo "Managed Server Http SSL Port=7301"
nc -zv $OMS_HOSTNAME 7301
echo
echo
echo "Enterprise Manager Upload Http SSL Port=4903"
nc -zv $OMS_HOSTNAME 4903
echo
echo
echo "Enterprise Manager Central Console Http SSL Port=7803"
nc -zv $OMS_HOSTNAME 7803

