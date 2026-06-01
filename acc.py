#!/bin/bash



$TIMP/.emcli/target_info.sh|grep pdb|grep -v ROOT |egrep 'A0|A3'|awk '{ print $1 "    " $4}'
