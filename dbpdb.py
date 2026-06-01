emcli list -resource="Targets" -bind="TargetType='oracle_pdb'" -columns="TARGET_NAME:60,TARGET_TYPE:20"|egrep 'oracle_pdb|oracle_database'|sort -k1
