SET SERVEROUTPUT ON;

DECLARE
  amt NUMBER;
  rate NUMBER;
  yrs NUMBER;
  si NUMBER;
BEGIN
  amt := &amount;
  rate := &rate;
  yrs := &years;
  si := (amt * rate * yrs) / 100;
  DBMS_OUTPUT.PUT_LINE('Simple Interest = ' || si);
END;
/
