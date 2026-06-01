SELECT target_name, target_type, COUNT(*) cnt
FROM   sysman.mgmt$metric_error_history
WHERE  target_type in ('oracle_database','oracle_pdb')
 --  AND  metric_name = 'UDM'
--   AND  error_message IS NOT NULL
AND  collection_timestamp > SYSDATE-30
GROUP BY target_name,target_type;
