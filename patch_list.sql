set linesize 230
set pagesize 200

col target_name format a35
col target_type format a15
col property_value format a20
col HOST_NAME format a40

-- create or replace view c##philli002.patch_list as
drop table patch_list;
create table patch_list as
select a.TARGET_NAME, b.property_value, a.HOST_NAME from sysman.mgmt$target a, sysman.MGMT$TARGET_PROPERTIES b
where a.target_type in ('oracle_database')
AND a.target_name not like '%CDB%'
AND b.property_name='Version'
AND a.TARGET_NAME=b.target_name
UNION
select a.TARGET_NAME, b.property_value,  a.HOST_NAME from sysman.mgmt$target a, sysman.MGMT$TARGET_PROPERTIES b
where a.target_type in ('oracle_pdb')
AND a.target_name not like '%ROOT%'
AND b.property_name='Version'
AND a.TARGET_NAME=b.target_name
order by HOST_NAME
desc
/
alter table patch_list rename column TARGET_NAME to database;
alter table patch_list rename column property_value to version;

create or replace view hms as select * from patch_list where database like '%HMS%'
/
create or replace view hps as select * from patch_list where database like '%HPS%'
/
create or replace view gis as select * from patch_list where database like '%GIS%'
/
create or replace view wvs as select * from patch_list where database like '%WVS%'
/
create or replace view doc as select * from patch_list where database like '%DOC%'
/

