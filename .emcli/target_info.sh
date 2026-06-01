sync
emcli list -sql='select TARGET_NAME, TARGET_TYPE, TYPE_QUALIFIER1,TYPE_QUALIFIER4 , HOST_NAME from sysman.mgmt$target order by host_name, target_type' -script

