SET SERVEROUTPUT ON;

DECLARE
  dept NUMBER;
  cnt NUMBER := 0;
  DEPT_NOT_AVAILABLE EXCEPTION;
  CURSOR c1 IS SELECT * FROM STAFF WHERE Dno = dept;
BEGIN
  dept := &dno;
  FOR r IN c1 LOOP
    INSERT INTO STAFF_BACKUP VALUES (r.SID, r.SName, r.Dno, r.Dname,
      r.Gender, r.Age, r.BasicPay);
    cnt := cnt + 1;
  END LOOP;

  IF cnt = 0 THEN
    RAISE DEPT_NOT_AVAILABLE;
  END IF;

  DBMS_OUTPUT.PUT_LINE(cnt || ' records inserted');
EXCEPTION
  WHEN DEPT_NOT_AVAILABLE THEN
    DBMS_OUTPUT.PUT_LINE('Department not available');
END;
/
