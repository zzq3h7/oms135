select target_name, TARGET_TYPE, AVAILABILITY_STATUS from sysman.MGMT$AVAILABILITY_CURRENT
where target_type in('oracle_pdb','oracle_database')
and target_name not like '%ROOT%'
/
