set linesize 230
set feedback off

col AUDIT_TRAIL format a30
col  LAST_ARCHIVE_TS  format a35
col  DATABASE_ID   format 999999999999
col  CONTAINER_GUID  format a40

select a.AUDIT_TRAIL,a.LAST_ARCHIVE_TS,a.DATABASE_ID,v.name from dba_audit_mgmt_last_arch_ts a, v$containers v
where a.DATABASE_ID=v.DBID
/

