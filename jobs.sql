SELECT job_name, job_owner, job_type, start_time,schedule_type
FROM   sysman.mgmt$jobs
WHERE  NVL(end_time,SYSDATE+1) > SYSDATE
  AND  is_library     = 0
  AND  schedule_type != 'One Time';
