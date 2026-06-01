SET SERVEROUTPUT ON

DEClARE
rc sys_refcursor;
C INT;
BEGIN
 select sys_context('USERENV', 'CON_ID') INTO C from dual;
   IF C <= 1  THEN open rc for select a.name, b.host_name from v$database a, V$instance b;
dbms_sql.return_result(rc);
ELSE open rc for select a.name,b.host_name from v$pdbs a, v$instance b;
dbms_sql.return_result(rc);
   END IF;
END;
/
SET SERVEROUTPUT OFF

