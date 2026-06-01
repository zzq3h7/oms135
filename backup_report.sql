set linesize 230
set pagesize 100

col database format a20
col status format a10
-- @on
select b.description database, b.CDB, b.PDB, a.FULL_BACKUP, a.ARCH_BACKUP, a.INCR_LEVEL_0_BACKUP, a.INCR_LEVEL_1_BACKUP, a.FULL_BACKUP_AGE, a.ARCH_BACKUP_AGE, a.BACKUP_STATUS status
from c##philli002.backup_report a, c##philli002.dbnames b
where a.NAME=b.CDB
order by a.BACKUP_STATUS
desc
/

