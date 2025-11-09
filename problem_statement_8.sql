🎯 GOAL

You’ll:

Create a Student table (with class, address, grades, attendance, etc.).

Create a Sequence to automatically generate unique student_ids.

Create a View to summarize student performance and attendance.

Create an Index on student_name for faster lookups.

🪟 STEP 1 — Open Oracle Live SQL

Go to 👉 https://livesql.oracle.com

Login or sign up (free).

Click SQL Worksheet (top right).

📜 STEP 2 — Copy & Paste the Full Script

Paste this entire code 👇 into the editor.

-- Problem Statement 8: Student Database Management using Sequence, View, and Index

-- Enable output
SET SERVEROUTPUT ON;

-- 1️⃣ Drop existing tables if they exist (to avoid duplicate errors)
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Student';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

-- 2️⃣ Create the Student table
CREATE TABLE Student (
  student_id    NUMBER PRIMARY KEY,
  student_name  VARCHAR2(50) NOT NULL,
  class         VARCHAR2(10),
  address       VARCHAR2(100),
  subject_name  VARCHAR2(50),
  grades        VARCHAR2(2),
  attendance    NUMBER(5,2),  -- percentage e.g., 92.5
  enrol_date    DATE
);

-- 3️⃣ Create a Sequence for unique student IDs
CREATE SEQUENCE student_seq
  START WITH 1001
  INCREMENT BY 1
  NOCACHE
  NOCYCLE;

-- 4️⃣ Insert sample data using the sequence
INSERT INTO Student VALUES (student_seq.NEXTVAL, 'Amit Sharma',   'FYBSc', 'Pune', 'DBMS', 'A', 95.0, SYSDATE - 20);
INSERT INTO Student VALUES (student_seq.NEXTVAL, 'Riya Patil',    'FYBSc', 'Mumbai', 'OS', 'B', 88.5, SYSDATE - 15);
INSERT INTO Student VALUES (student_seq.NEXTVAL, 'Sohan Deshmukh','SYBSc', 'Nashik', 'WT', 'A', 98.0, SYSDATE - 25);
INSERT INTO Student VALUES (student_seq.NEXTVAL, 'Priya Mehta',   'SYBSc', 'Nagpur', 'CN', 'C', 75.0, SYSDATE - 10);
INSERT INTO Student VALUES (student_seq.NEXTVAL, 'Rohan Kale',    'TYBSc', 'Aurangabad', 'AI', 'B', 85.0, SYSDATE - 5);
COMMIT;

-- 5️⃣ Create a View to summarize student performance and attendance
CREATE OR REPLACE VIEW student_summary AS
SELECT
  class,
  COUNT(student_id) AS total_students,
  ROUND(AVG(attendance),2) AS avg_attendance,
  COUNT(CASE WHEN grades = 'A' THEN 1 END) AS total_A_grade,
  COUNT(CASE WHEN grades = 'B' THEN 1 END) AS total_B_grade,
  COUNT(CASE WHEN grades = 'C' THEN 1 END) AS total_C_grade
FROM Student
GROUP BY class;

-- 6️⃣ Create an Index on student_name for faster search
CREATE INDEX idx_student_name ON Student(student_name);

-- 7️⃣ Display results
PROMPT ✅ Student Table:
SELECT * FROM Student;

PROMPT ✅ Student Summary View:
SELECT * FROM student_summary;

PROMPT ✅ Indexes in the schema:
SELECT index_name, table_name, column_name
FROM user_ind_columns
WHERE table_name = 'STUDENT';

▶️ STEP 3 — Run the Script

Click “Run Script” ▶️

You’ll see:

✅ Tables created

✅ Data inserted

✅ View created

✅ Index created

✅ Output displayed

📊 SAMPLE OUTPUT
STUDENT Table
STUDENT_ID	STUDENT_NAME	CLASS	ADDRESS	SUBJECT_NAME	GRADES	ATTENDANCE	ENROL_DATE
1001	Amit Sharma	FYBSc	Pune	DBMS	A	95.0	20-OCT-25
1002	Riya Patil	FYBSc	Mumbai	OS	B	88.5	25-OCT-25
1003	Sohan Deshmukh	SYBSc	Nashik	WT	A	98.0	15-OCT-25
1004	Priya Mehta	SYBSc	Nagpur	CN	C	75.0	30-OCT-25
1005	Rohan Kale	TYBSc	Aurangabad	AI	B	85.0	04-NOV-25
STUDENT_SUMMARY View
CLASS	TOTAL_STUDENTS	AVG_ATTENDANCE	TOTAL_A_GRADE	TOTAL_B_GRADE	TOTAL_C_GRADE
FYBSc	2	91.75	1	1	0
SYBSc	2	86.50	1	0	1
TYBSc	1	85.00	0	1	0
Index List
INDEX_NAME	TABLE_NAME	COLUMN_NAME
IDX_STUDENT_NAME	STUDENT	STUDENT_NAME
🧠 KEY CONCEPTS EXPLAINED
Concept	Explanation
Sequence	Automatically generates unique IDs (used for student_id).
View	Virtual table summarizing data (used to show average attendance & grade counts).
Index	Speeds up queries when searching/filtering by student_name.
ROUND(AVG())	Used to format attendance percentage neatly.
CASE WHEN	Counts specific grade types within the GROUP BY query.
🧪 TESTING EXTRA

You can try:

-- Insert new student
INSERT INTO Student VALUES (student_seq.NEXTVAL, 'Tejas Tambe', 'TYBSc', 'Pune', 'AI', 'A', 97.5, SYSDATE);
COMMIT;

-- Check if the view auto-updates
SELECT * FROM student_summary;


The view will automatically show updated totals — no need to recreate it.