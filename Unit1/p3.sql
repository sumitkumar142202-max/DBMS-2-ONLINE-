SET SERVEROUTPUT ON;

DECLARE
  id NUMBER;
  nm STAFF.SName%TYPE;
  basic NUMBER;
  da NUMBER;
  hra NUMBER;
  med NUMBER := 500;
  pf NUMBER;
  gross NUMBER;
BEGIN
  id := &sid;
  SELECT SName, BasicPay INTO nm, basic FROM STAFF WHERE SID = id;

  da := basic * 0.5;
  hra := basic * 0.15;
  pf := basic * 0.1;
  gross := basic + (da + hra + med) - pf;

  DBMS_OUTPUT.PUT_LINE('Name = ' || nm);
  DBMS_OUTPUT.PUT_LINE('Basic = ' || basic);
  DBMS_OUTPUT.PUT_LINE('Gross Pay = ' || gross);
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Staff not found');
END;
/
