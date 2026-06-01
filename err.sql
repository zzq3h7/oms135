SELECT   target_name, metric_name, COUNT(*),
         TO_CHAR(MAX(collection_timestamp),'DD-MON-YYYY HH24:MI:SS')
FROM     sysman.mgmt$alert_current
WHERE    target_type = 'oracle_database'
GROUP BY target_name, metric_name
order by TARGET_NAME;
