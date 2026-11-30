SET SERVEROUTPUT ON;

DECLARE
  id NUMBER;
  r STUDENT_MARKS%ROWTYPE;
  tot NUMBER;
  per NUMBER;
  gr VARCHAR2(10);
BEGIN
  id := &stud_id;
  SELECT * INTO r FROM STUDENT_MARKS WHERE Stud_ID = id;

  tot := r.M1 + r.M2 + r.M3 + r.M4 + r.M5;
  per := tot / 5;

  IF per >= 75 THEN
    gr := 'Distinction';
  ELSIF per >= 60 THEN
    gr := 'First';
  ELSIF per >= 50 THEN
    gr := 'Second';
  ELSIF per >= 35 THEN
    gr := 'Pass';
  ELSE
    gr := 'Fail';
  END IF;

  UPDATE STUDENT_MARKS SET Total = tot, Percentage = per, Grade = gr WHERE Stud_ID = id;

  DBMS_OUTPUT.PUT_LINE('Name = ' || r.Stud_Name);
  DBMS_OUTPUT.PUT_LINE('Total = ' || tot);
  DBMS_OUTPUT.PUT_LINE('Percentage = ' || per);
  DBMS_OUTPUT.PUT_LINE('Grade = ' || gr);
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Student not found');
END;
/
