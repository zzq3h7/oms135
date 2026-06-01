#!/bin/bash

export SOFTWARE_DIR=/u01/app/oracle/software
export TEMP_DIR=/u02/software


#sudo mkdir -p /u01/app
#sudo chown oracle:oinstall /u01/app
#mkdir -p /u01/app/oracle/software
#mkdir -p /u01/app/oracle/middleware
#mkdir -p /u01/app/oracle/agent



cd $SOFTWARE_DIR

# wget https://nexus.cerf-o.azure.amsterdam.nl/repository/Automation-binaries/Oracle/oms/em135/em13500_linux64.bin
# wget https://nexus.cerf-o.azure.amsterdam.nl/repository/Automation-binaries/Oracle/oms/em135/em13500_linux64-2.zip
# wget https://nexus.cerf-o.azure.amsterdam.nl/repository/Automation-binaries/Oracle/oms/em135/em13500_linux64-3.zip
# wget https://nexus.cerf-o.azure.amsterdam.nl/repository/Automation-binaries/Oracle/oms/em135/em13500_linux64-4.zip
# wget https://nexus.cerf-o.azure.amsterdam.nl/repository/Automation-binaries/Oracle/oms/em135/em13500_linux64-5.zip


# chmod +x $SOFTWARE_DIR/*.bin
$SOFTWARE_DIR/em13500_linux64.bin -silent -responseFile /opt/oracle/.timp/new_install.rsp -J-Djava.io.tmpdir=$TEMP_DIR -invPtrLoc /etc/oraInst.loc


#sudo sh /u01/app/oracle/middleware/allroot.sh
