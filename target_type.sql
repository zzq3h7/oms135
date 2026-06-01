set linesize 200
set pagesize 999
col TYPE_DISPLAY_NAME format a30
col TARGET_TYPE format a30

select TARGET_TYPE, TYPE_DISPLAY_NAME
from mgmt_target_types
order by 1;
