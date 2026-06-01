#emcli list -resource=TargetProperties -search="TARGET_TYPE='oracle_database'" -search="PROPERTY_NAME='DBVersion'" -columns="TARGET_NAME,PROPERTY_NAME,PROPERTY_TYPE,PROPERTY_VALUE" -colsize="TARGET_NAME:35"
#emcli list -resource=TargetProperties -search="TARGET_TYPE='oracle_database'" -search="PROPERTY_NAME='DBVersion'" -columns="TARGET_NAME,PROPERTY_NAME,PROPERTY_VALUE" -colsize="TARGET_NAME:35"
emcli list -resource=TargetProperties -search="TARGET_TYPE='oracle_database'" -search="PROPERTY_NAME='Version'" -columns="TARGET_NAME,PROPERTY_VALUE" -colsize="TARGET_NAME:35" |grep -v CDB|sort -k2
emcli list -resource=TargetProperties -search="TARGET_TYPE='oracle_pdb'" -search="PROPERTY_NAME='Version'" -columns="TARGET_NAME,PROPERTY_VALUE" -colsize="TARGET_NAME:35" |grep -v ROOT|sort -k2
