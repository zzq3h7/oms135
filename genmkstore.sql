set pages 0
set linesize 230

set feedback off
spool xx.sh
prompt #oracle_pdb's
prompt export DBPW=
prompt
select 'echo $DBPWD|mkstore -wrl /opt/oracle/.timp/.wallet -createCredential '||substr(t.target_name, 23)||' C##PHILLI002 $DBPWD'
from SYSMAN.MGMT_TARGETS t, SYSMAN.MGMT_TARGET_PROPERTIES p1, SYSMAN.MGMT_TARGET_PROPERTIES p2, SYSMAN.MGMT_TARGET_PROPERTIES p3
where 1=1
 and t.target_type='oracle_pdb'
and t.target_name not like '%ROOT%'
and t.target_guid = p1.target_guid
and t.target_guid = p2.target_guid
and t.target_guid = p3.target_guid(+)
and p1.property_name='MachineName'
and p2.property_name='Port'
and p3.property_name(+)='ServiceName'
order by 1
/
prompt #oracle_database's
select 'echo $DBPWD|mkstore -wrl /opt/oracle/.timp/.wallet -createCredential '||substr(t.target_name, 1, 8)||' C##PHILLI002 $DBPWD'
from SYSMAN.MGMT_TARGETS t, SYSMAN.MGMT_TARGET_PROPERTIES p1, SYSMAN.MGMT_TARGET_PROPERTIES p2, SYSMAN.MGMT_TARGET_PROPERTIES p3
where 1=1
 and t.target_type='oracle_database'
and t.target_guid = p1.target_guid
and t.target_guid = p2.target_guid
and t.target_guid = p3.target_guid(+)
and p1.property_name='MachineName'
and p2.property_name='Port'
and p3.property_name(+)='ServiceName'
order by 1
/
spool off
set feedback on
set pages 100

