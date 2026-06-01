#!/bin/bash

#1. Stop OMS

export OMS_HOME=/u01/app/oracle/middleware
export EM_INSTANCE_BASE=/u01/app/oracle



$OMS_HOME/bin/emctl stop oms -all -force

#2. Get the process id of leftover processes

ps -ef | grep EMGC_ADMINSERVER
ps -ef | grep EMGC_OMS1
ps -ef | grep java

#3. Kill the left over OMS java processes

#$kill -9 <PID>

#4. Delete the following files (if they exist):

rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/EMGC_OMS1/data/store/diagnostics/WLS_DIAGNOSTICS000000.DAT
rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/EMGC_OMS1/data/store/default/_WLS_EMGC_OMS1000000.DAT
rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/EMGC_ADMINSERVER/data/store/diagnostics/WLS_DIAGNOSTICS000000.DAT
rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/EMGC_ADMINSERVER/data/store/default/_WLS_EMGC_ADMINSERVER000000.DAT

rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/config/config.lok
rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/EMGC_OMS1/tmp/EMGC_OMS1.lok
rm EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/EMGC_ADMINSERVER/tmp/EMGC_ADMINSERVER.lok

#If the OEM is configured with BIP, remove the following files as well:

rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/BIP/data/store/diagnostics/WLS_DIAGNOSTICS000000.DAT
rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/BIP/data/store/default/_WLS_BIP000000.DAT
rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/BIP/tmp/BIP.lok

#5. Delete ONLY *.lck, *.pid and *.state files in the following locations. Do NOT delete any other files. Do NOT delete the directories themselves:

rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/EMGC_OMS1/data/nodemanager/*.lck, *.pid, *.state
rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/EMGC_ADMINSERVER/data/nodemanager/*.lck, *.pid, *.state
rm $EM_INSTANCE_BASE/gc_inst/user_projects/domains/GCDomain/servers/BIP/data/nodemanager/*.lck, *.pid, *.state

#. Start OMS

$OMS_HOME/bin/emctl start oms
