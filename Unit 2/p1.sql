SET SERVEROUTPUT ON;

BEGIN
  UPDATE STAFF SET BasicPay = BasicPay + BasicPay * 0.1 WHERE Dno = 10;

  IF SQL%FOUND THEN
    DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' records updated');
  ELSE
    DBMS_OUTPUT.PUT_LINE('No records found in department 10');
  END IF;
END;
/
