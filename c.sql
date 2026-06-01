SELECT job_owner, COUNT(*) cnt
FROM   sysman.mgmt$job_annotations
WHERE  job_status = 'FAILED'
  AND  occurrence_timestamp > SYSDATE-30
GROUP BY job_owner;
