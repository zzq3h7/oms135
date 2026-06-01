!/bin/bash
export SOFTWARE_DIR=/u01/app/oracle/software
export TEMP_DIR=/u02/software


$SOFTWARE_DIR/em13500_linux64.bin -getResponseFileTemplates -outputLoc /opt/oracle/.timp -J-Djava.io.tmpdir=$TEMP_DIR
