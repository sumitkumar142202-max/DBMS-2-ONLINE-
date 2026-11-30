SET SERVEROUTPUT ON;

DECLARE
  CURSOR cd IS SELECT DISTINCT Dno, Dname FROM STAFF ORDER BY Dno;
  CURSOR cs(d NUMBER) IS SELECT SName, BasicPay FROM STAFF WHERE Dno = d;
  gross NUMBER;
  total NUMBER;
BEGIN
  FOR x IN cd LOOP
    DBMS_OUTPUT.PUT_LINE('Department : ' || x.Dname);
    total := 0;
    FOR y IN cs(x.Dno) LOOP
      gross := y.BasicPay + (y.BasicPay * 0.5 + y.BasicPay * 0.15 + 500)
               - y.BasicPay * 0.1;
      total := total + gross;
      DBMS_OUTPUT.PUT_LINE(y.SName || '  ' || y.BasicPay);
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total Gross Pay = ' || total);
    DBMS_OUTPUT.PUT_LINE('');
  END LOOP;
END;
/
