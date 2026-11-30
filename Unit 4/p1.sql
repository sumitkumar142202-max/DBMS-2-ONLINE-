SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE inc_pay(d IN NUMBER, p IN NUMBER) AS
BEGIN
  UPDATE STAFF SET BasicPay = BasicPay + BasicPay * p / 100 WHERE Dno = d;
  DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' records updated');
END;
/

BEGIN
  inc_pay(&dno, &percent);
END;
/
