#!/bin/bash

/u01/app/oracle/middleware/bin/emctl stop oms -all
/u01/app/oracle/agent/agent_inst/bin/emctl stop agent

/u01/app/oracle/middleware/bin/emctl start oms
/u01/app/oracle/agent/agent_inst/bin/emctl start agent
