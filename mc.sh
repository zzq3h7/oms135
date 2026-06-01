#!/bin/bash


export TNS_ADMIN=/opt/oracle/.timp/.tns


echo
echo HERMES
echo

$TIMP/.emcli/target_status.sh|egrep 'pdb|database'|egrep EP|grep HMS

echo
echo HERPES
echo

$TIMP/.emcli/target_status.sh|egrep 'pdb|database'|egrep EP|grep HPS

echo
echo GOGIS
echo

$TIMP/.emcli/target_status.sh|egrep 'pdb|database'|egrep EP|grep GIS

echo
echo NISE
echo

$TIMP/.emcli/target_status.sh|egrep 'pdb|database'|egrep EP|grep NIS

echo
echo DOCWERKER
echo

$TIMP/.emcli/target_status.sh|egrep 'pdb|database'|egrep EP|grep DOC

echo
echo BRK
echo

$TIMP/.emcli/target_status.sh|egrep 'pdb|database'|egrep EP|grep BRK

echo
echo WVS
echo

$TIMP/.emcli/target_status.sh|egrep 'pdb|database'|egrep EP|grep WVS

echo
echo ETL
echo

$TIMP/.emcli/target_status.sh|egrep 'pdb|database'|grep E0|egrep -v 'ROOT|CDB9E08P'

echo
echo OEM and Catalog
echo

$TIMP/.emcli/target_status.sh|egrep 'pdb|database'|egrep 'REP|CAT|OMS'

echo
echo
echo Backups
echo

sqlplus -S /@gecatp01 << !
@backup_report
exit
!

