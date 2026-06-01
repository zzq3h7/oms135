set linesize 200
col resource_name format a25
col limit format a25



select resource_name, limit from dba_profiles
where limit !='UNLIMITED' and
profile='OEMCC' and
resource_name not in('PASSWORD_VERIFY_FUNCTION','PASSWORD_LOCK_TIME','PASSWORD_ROLLOVER_TIME')
/

