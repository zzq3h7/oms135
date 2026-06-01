#!/bin/bash

cp /u01/app/oracle/middleware/sysman/install/EMDeinstall.pl /u02/software

/u01/app/oracle/middleware/perl/bin/perl /u02/software/EMDeinstall.pl -mwHome /u01/app/oracle/middleware -stageLoc /u02/software
