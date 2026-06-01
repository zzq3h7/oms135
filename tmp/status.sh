#!/bin/bash

/u01/app/oracle/middleware/bin/emctl status oms -details -sysman_pwd Q6GN2G263UH7
echo
echo
echo
/u01/app/oracle/agent/agent_inst/bin/emctl status agent
