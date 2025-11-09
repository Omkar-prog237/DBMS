/* 
==========================================================
📘 Problem Statement – 3
==========================================================
1️⃣ Write a PL/SQL block of code using a **parameterized cursor** that will merge 
   the data available in the newly created table `N_Roll_Call` with the data 
   available in the table `O_Roll_Call`.

   ➤ If the data in the first table (N_Roll_Call) already exists in the second 
     table (O_Roll_Call), then that data should be **skipped** (not inserted again).

==========================================================
*/


/*==========================================================
Step 1: Create the Tables
==========================================================*/

CREATE TABLE O_Roll_Call (
    roll_no INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE N_Roll_Call (
    roll_no INT,
    name VARCHAR(50)
);


/*==========================================================
Step 2: Insert Sample Data
==========================================================*/

-- Existing (old) roll call data
INSERT INTO O_Roll_Call VALUES (1, 'Rahul');
INSERT INTO O_Roll_Call VALUES (2, 'Sneha');
INSERT INTO O_Roll_Call VALUES (3, 'Amit');

-- Newly received data
INSERT INTO N_Roll_Call VALUES (2, 'Sneha');  -- duplicate (should skip)
INSERT INTO N_Roll_Call VALUES (3, 'Amit');   -- duplicate (should skip)
INSERT INTO N_Roll_Call VALUES (4, 'Priya');  -- new (should insert)
INSERT INTO N_Roll_Call VALUES (5, 'Rohit');  -- new (should insert)


/*==========================================================
Step 3: Write the PL/SQL Block Using Parameterized Cursor
==========================================================
Explanation:
- A **parameterized cursor** allows us to pass values (like roll numbers)
  into the cursor when we open it.
- We’ll check if a record from N_Roll_Call already exists in O_Roll_Call.
  If not, we’ll insert it.

==========================================================*/

SET SERVEROUTPUT ON;

DECLARE
    -- Declare variables to store data fetched from cursor
    v_roll  N_Roll_Call.roll_no%TYPE;
    v_name  N_Roll_Call.name%TYPE;
    v_count NUMBER;

    -- Parameterized cursor (takes roll_no as a parameter)
    CURSOR cur_roll (p_roll N_Roll_Call.roll_no%TYPE) IS
        SELECT roll_no, name FROM N_Roll_Call WHERE roll_no = p_roll;
BEGIN
    -- Loop through all rows of N_Roll_Call
    FOR rec IN (SELECT * FROM N_Roll_Call) LOOP
        -- Check if record already exists in O_Roll_Call
        SELECT COUNT(*) INTO v_count 
        FROM O_Roll_Call
        WHERE roll_no = rec.roll_no;

        IF v_count = 0 THEN
            -- If not found, open cursor for this roll_no
            OPEN cur_roll(rec.roll_no);
            FETCH cur_roll INTO v_roll, v_name;

            -- Insert into O_Roll_Call
            INSERT INTO O_Roll_Call VALUES (v_roll, v_name);
            DBMS_OUTPUT.PUT_LINE('Inserted: ' || v_name);

            CLOSE cur_roll;
        ELSE
            -- If already present, skip
            DBMS_OUTPUT.PUT_LINE('Skipped (Already Exists): ' || rec.name);
        END IF;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('✅ Merge Completed Successfully!');
END;
/
-- '/' executes the PL/SQL block in Oracle


/*==========================================================
Step 4: Verify the Merged Data
==========================================================*/

SELECT * FROM O_Roll_Call;
/


/*==========================================================
✅ Expected Output
==========================================================
ROLL_NO | NAME
-------- + ---------
1       | Rahul
2       | Sneha
3       | Amit
4       | Priya
5       | Rohit

Console Output:
---------------
Skipped (Already Exists): Sneha
Skipped (Already Exists): Amit
Inserted: Priya
Inserted: Rohit
✅ Merge Completed Successfully!
==========================================================*/


/*==========================================================
🧠 Key Concepts Used
==========================================================
🔹 **Cursor** → A pointer that allows row-by-row access to query results.
🔹 **Parameterized Cursor** → A cursor that accepts input values when opened.
    Example: `CURSOR cur_name(p_id NUMBER) IS SELECT * FROM table WHERE id=p_id;`

🔹 **%TYPE** → Matches variable data type with a column’s data type.
    Example: `v_roll N_Roll_Call.roll_no%TYPE;`

🔹 **COUNT(*) INTO variable** → Used to check if a record exists in a table.

🔹 **DBMS_OUTPUT.PUT_LINE** → Prints a message to the SQL console.

🔹 **LOOP / FOR Loop** → Used for iterating through all records.

🔹 **IF condition** → Used for decision-making (checking duplicates here).

🔹 **SET SERVEROUTPUT ON** → Enables display of output messages on screen.
==========================================================
*/
