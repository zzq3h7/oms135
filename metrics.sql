col metric_name format a40
col metric_column format a40
col metric_label format a50
col metric_column format a40

SELECT distinct metric_name,
metric_column,
metric_label,
metric_column
FROM sysman.MGMT$METRIC_DAILY
where metric_name like 'aud%'
ORDER BY 1,2,3
/
