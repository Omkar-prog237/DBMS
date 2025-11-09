🧩 PART 1 — Install and Start MongoDB on Ubuntu
🧱 Step 1: Check if MongoDB is Installed
Open your Ubuntu terminal and type:
mongosh --version

If it shows a version (e.g. 1.14.0), MongoDB is already installed ✅
If it says “command not found”, install it using these steps 👇

🧠 Step 2: Install MongoDB (if not installed)
Run these commands one by one:
sudo apt update
sudo apt install -y mongodb-org

Then start the MongoDB service:
sudo systemctl start mongod

And enable it to start automatically on boot:
sudo systemctl enable mongod

✅ Check if MongoDB is running:
sudo systemctl status mongod

You should see:
active (running) 💚

🧩 PART 2 — Run MongoDB Shell (CLI)
Now open the shell by typing:
mongosh

You’ll see a prompt like this:
test>

That means MongoDB is ready to use.

🧩 PART 3 — Perform the CRUD Practical (Problem Statement 4)
You can copy and paste the following commands directly inside the Mongo shell (mongosh) 👇

🧾 MongoDB CRUD Practical
// Use or create a new database
use collegeDB;

// Create Teachers collection with data
db.Teachers.insertMany([
  { Tname: "Praveen", dno: 1, dname: "Computer", experience: 5, salary: 12000, date_of_joining: "2018-06-15" },
  { Tname: "Sneha", dno: 2, dname: "IT", experience: 3, salary: 9500, date_of_joining: "2020-07-10" },
  { Tname: "Rohit", dno: 3, dname: "E&TC", experience: 7, salary: 15000, date_of_joining: "2016-09-01" },
  { Tname: "Priya", dno: 4, dname: "Computer", experience: 10, salary: 18000, date_of_joining: "2014-05-20" },
  { Tname: "Amit", dno: 5, dname: "IT", experience: 2, salary: 8000, date_of_joining: "2022-01-01" }
]);

// Create Students collection with data
db.Students.insertMany([
  { Sname: "Rahul", roll_no: 1, class: "FY" },
  { Sname: "Sneha", roll_no: 2, class: "SY" },
  { Sname: "Amit", roll_no: 3, class: "TY" },
  { Sname: "XYZ", roll_no: 4, class: "FY" }
]);

// 1️⃣ Find information about all teachers alphabetically
db.Teachers.find().sort({ Tname: 1 }).pretty();

// 2️⃣ Find information about all teachers of Computer department
db.Teachers.find({ dname: "Computer" }).pretty();

// 3️⃣ Find information about teachers of Computer, IT, and E&TC departments
db.Teachers.find({ dname: { $in: ["Computer", "IT", "E&TC"] } }).pretty();

// 4️⃣ Find teachers of Computer, IT, and E&TC with salary >= 10000
db.Teachers.find({ dname: { $in: ["Computer", "IT", "E&TC"] }, salary: { $gte: 10000 } }).pretty();

// 5️⃣ Find student info where roll_no = 2 OR Sname = "XYZ"
db.Students.find({ $or: [{ roll_no: 2 }, { Sname: "XYZ" }] }).pretty();

// 6️⃣ Update experience of teacher 'Praveen' to 10 years (insert if not exists)
db.Teachers.updateOne(
  { Tname: "Praveen" },
  { $set: { experience: 10 } },
  { upsert: true }
);

// 7️⃣ Update department of all teachers in IT department to COMP
db.Teachers.updateMany({ dname: "IT" }, { $set: { dname: "COMP" } });

// 8️⃣ Find teacher names and experience
db.Teachers.find({}, { Tname: 1, experience: 1, _id: 0 });

// 9️⃣ Delete all documents from Teachers collection having IT dept
db.Teachers.deleteMany({ dname: "IT" });

// 🔟 Display first 3 documents in ascending order using pretty()
db.Teachers.find().sort({ Tname: 1 }).limit(3).pretty();


🧩 PART 4 — Verify Data
After running, you can check:
show dbs
use collegeDB
show collections
db.Teachers.find().pretty()
db.Students.find().pretty()


🧩 PART 5 — (Optional) Run from a JS File
If you want to store all queries in a file (for practical submission):


Create a file in your Ubuntu folder:
nano mongodb_crud.js



Paste the same code inside the file and save (Ctrl + O, Enter, Ctrl + X).


Then execute it in MongoDB:
mongosh < mongodb_crud.js



MongoDB will run all your commands automatically ✅

✅ Summary Table
TaskCommand TypeExampleStart MongoDBServicesudo systemctl start mongodOpen ShellCLImongoshCreate DBMongo commanduse collegeDBInsert DataCRUDinsertMany()Read DataCRUDfind()Update DataCRUDupdateOne(), updateMany()Delete DataCRUDdeleteMany()Sort & LimitQuery.sort({Tname:1}).limit(3).pretty()

Would you like me to give you a ready-to-run .js file (mongodb_crud.js) version for Ubuntu (you can copy–paste and execute with one command)?
I can make it cleanly formatted for your lab practical submission.