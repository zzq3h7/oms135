#!/bin/bash



#$TIMP/.emcli/target_info.sh|egrep 'CDB5E22E|CDB975FE|CDBA8C8P|CDBEF22P|CDB80C0P'|grep pdb|grep -v ROOT |grep P0|awk '{ print $1 "    " $4}'
$TIMP/.emcli/target_info.sh|grep pdb|grep -v ROOT |grep P0|awk '{ print $1 "    " $4}'
