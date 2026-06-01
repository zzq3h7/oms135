#!/bin/bash



$TIMP/.emcli/target_info.sh|grep pdb|grep -v ROOT |grep T0|awk '{ print $1 "    " $4}'
