col target_name format a38
col NAME format a35
col STORAGE_LAYER format a20
col SIZEB format 999,999,999,999,999
col USEDB format 999,999,999,999,999
col FREEB format 999,999,999,999,999
col PCT_FULL format 99.99
drop table storage
/
create table storage as
select TARGET_NAME, NAME, STORAGE_LAYER, SIZEB, USEDB, FREEB, USEDB/SIZEB*100 pct_full from sysman.MGMT$STORAGE_REPORT_DATA
where 1=1
and name like '/u0%' or name like '/home%' or name like '/opt/oracle%'
order by 1, 2
/

