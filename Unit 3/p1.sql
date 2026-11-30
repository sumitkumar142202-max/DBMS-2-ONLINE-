SET SERVEROUTPUT ON;

DECLARE
  a NUMBER;
  b NUMBER;
  c NUMBER;
BEGIN
  a := &num1;
  b := &num2;
  c := a / b;
  DBMS_OUTPUT.PUT_LINE('Result = ' || c);
EXCEPTION
  WHEN ZERO_DIVIDE THEN
    DBMS_OUTPUT.PUT_LINE('Cannot divide by zero');
END;
/
