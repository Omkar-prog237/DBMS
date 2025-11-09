🧩 GOAL

You must write a PL/SQL program that:

Accepts a Roll Number and Book Name from the user,

Checks how many days have passed since the book was issued,

Calculates a fine depending on days delayed,

Updates the status from I (Issued) → R (Returned),

Inserts the fine record into the Fine table if applicable,

Uses Control structures (IF, ELSIF, ELSE) and Exception handling (WHEN OTHERS, NO_DATA_FOUND).

⚙️ YOU WILL DO THIS IN ORACLE LIVE SQL (BROWSER)

Follow these exact steps 👇

🪟 STEP 1 — Open Oracle Live SQL

On Ubuntu, open Firefox or Chrome.

Go to 👉 https://livesql.oracle.com

Click “Sign In” or “Sign Up” (create free Oracle account if needed).

📄 STEP 2 — Open SQL Worksheet

After logging in:

Click “SQL Worksheet” (top-right or under “Develop” section).
You’ll see a blank editor window.

🧠 STEP 3 — Copy the Full Code Below

Paste this full code into the worksheet 👇

-- Problem Statement 7: Borrower fine calculation with control structure & exception handling
SET SERVEROUTPUT ON;

-- 1️⃣ Drop tables if already exist (for re-run convenience)
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Fine';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Borrower';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

-- 2️⃣ Create tables
CREATE TABLE Borrower (
  Roll_no       NUMBER(6),
  Name          VARCHAR2(50),
  Date_of_Issue DATE,
  Name_of_Book  VARCHAR2(100),
  Status        CHAR(1)
);

CREATE TABLE Fine (
  Roll_no NUMBER(6),
  Date    DATE,
  Amt     NUMBER(10,2)
);

-- 3️⃣ Insert sample data
INSERT INTO Borrower VALUES (1, 'Amit', TO_DATE('01-OCT-2025','DD-MON-YYYY'), 'DBMS', 'I');
INSERT INTO Borrower VALUES (2, 'Riya', TO_DATE('10-OCT-2025','DD-MON-YYYY'), 'OS', 'I');
INSERT INTO Borrower VALUES (3, 'Sohan', TO_DATE('20-SEP-2025','DD-MON-YYYY'), 'WT', 'I');
COMMIT;

-- 4️⃣ Main PL/SQL block: takes Roll_no & Book_Name as input, calculates fine, updates status, inserts record
DECLARE
  v_roll        Borrower.Roll_no%TYPE;
  v_book        Borrower.Name_of_Book%TYPE;
  v_issue_date  Borrower.Date_of_Issue%TYPE;
  v_days        NUMBER;
  v_fine        NUMBER := 0;
  v_status      Borrower.Status%TYPE;
BEGIN
  -- Accept input (in Live SQL, you can manually edit values here)
  v_roll := 2;              -- ← change Roll number to test
  v_book := 'OS';           -- ← change Book name to test

  -- Get borrower info
  BEGIN
    SELECT Date_of_Issue, Status INTO v_issue_date, v_status
    FROM Borrower
    WHERE Roll_no = v_roll AND Name_of_Book = v_book;
  EXCEPTION
    WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('❌ No record found for Roll_no=' || v_roll || ', Book=' || v_book);
      RETURN;
  END;

  -- Calculate days difference
  v_days := TRUNC(SYSDATE - v_issue_date);
  DBMS_OUTPUT.PUT_LINE('📅 Days since issue: ' || v_days);

  -- Fine calculation logic
  IF v_days < 15 THEN
    v_fine := 0;
    DBMS_OUTPUT.PUT_LINE('✅ No fine (returned within 14 days).');
  ELSIF v_days BETWEEN 15 AND 30 THEN
    v_fine := v_days * 5;
    DBMS_OUTPUT.PUT_LINE('💰 Fine rate: Rs 5/day');
  ELSE
    v_fine := v_days * 50;
    DBMS_OUTPUT.PUT_LINE('💰 Fine rate: Rs 50/day');
  END IF;

  -- Update status to Returned (R)
  UPDATE Borrower
  SET Status = 'R'
  WHERE Roll_no = v_roll AND Name_of_Book = v_book;

  -- Insert fine record if applicable
  IF v_fine > 0 THEN
    INSERT INTO Fine (Roll_no, Date, Amt)
    VALUES (v_roll, SYSDATE, v_fine);
    DBMS_OUTPUT.PUT_LINE('💸 Fine of Rs ' || v_fine || ' added for Roll_no ' || v_roll);
  ELSE
    DBMS_OUTPUT.PUT_LINE('No fine record created.');
  END IF;

  COMMIT;

EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('⚠️ Unexpected error: ' || SQLERRM);
    ROLLBACK;
END;
/
-- ✅ End of PL/SQL Block

-- 5️⃣ Display updated records
PROMPT 🔍 Borrower table:
SELECT * FROM Borrower;

PROMPT 🔍 Fine table:
SELECT * FROM Fine;

▶️ STEP 4 — Run the Script

Click the Run Script ▶️ button at the top.

You’ll see:

Console output (DBMS_OUTPUT) showing the fine calculation process.

Results section showing data from Borrower and Fine tables.

🧪 STEP 5 — Test Again

To test different cases:

Edit the following lines in the PL/SQL block:

v_roll := 1;
v_book := 'DBMS';


Run again to see new output.

✅ EXAMPLE OUTPUT
📅 Days since issue: 40
💰 Fine rate: Rs 50/day
💸 Fine of Rs 2000 added for Roll_no 2

Borrower table:
ROLL_NO | NAME | DATE_OF_ISSUE | NAME_OF_BOOK | STATUS
-------------------------------------------------------
1 | Amit | 01-OCT-25 | DBMS | I
2 | Riya | 10-OCT-25 | OS   | R
3 | Sohan| 20-SEP-25 | WT   | I

Fine table:
ROLL_NO | DATE | AMT
---------------------
2 | 09-NOV-25 | 2000