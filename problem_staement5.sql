⚙️ 🧩 Setup: Doing the MongoDB Aggregation Practical on Ubuntu
✅ Step 1 — Make sure MongoDB is installed

Run this in your Ubuntu terminal:

sudo apt update
sudo apt install -y mongodb


Start the MongoDB service:

sudo systemctl start mongodb


Then open the MongoDB shell:

mongosh


If it opens successfully, you’re ready!

✅ Step 2 — Create your MongoDB script file

In a new terminal tab, create a .js file for your practical:

gedit mongodb_aggregation.js


Now paste this entire code 👇 into it and save (Ctrl + S).

💻 Complete MongoDB Aggregation Practical Code
// ===============================================
// 📘 Problem Statement – 5: MongoDB Aggregation
// ===============================================
// Database: libraryDB
// Collection: books
// ===============================================

// 1️⃣ Switch (or create) database
use libraryDB;

// 2️⃣ Insert sample book data
db.books.deleteMany({}); // clear old data

db.books.insertMany([
  { title: "The Silent Patient", author: "Alex Michaelides", genre: "Mystery", price: 450, published_date: new Date("2019-02-05") },
  { title: "Dune", author: "Frank Herbert", genre: "Sci-Fi", price: 700, published_date: new Date("1965-06-01") },
  { title: "1984", author: "George Orwell", genre: "Fiction", price: 500, published_date: new Date("1949-06-08") },
  { title: "Educated", author: "Tara Westover", genre: "Non-Fiction", price: 550, published_date: new Date("2018-02-20") },
  { title: "The Martian", author: "Andy Weir", genre: "Sci-Fi", price: 650, published_date: new Date("2014-02-11") },
  { title: "Becoming", author: "Michelle Obama", genre: "Non-Fiction", price: 600, published_date: new Date("2018-11-13") },
  { title: "To Kill a Mockingbird", author: "Harper Lee", genre: "Fiction", price: 400, published_date: new Date("1960-07-11") },
  { title: "Foundation", author: "Isaac Asimov", genre: "Sci-Fi", price: 800, published_date: new Date("1951-06-01") },
  { title: "Gone Girl", author: "Gillian Flynn", genre: "Mystery", price: 500, published_date: new Date("2012-06-05") },
  { title: "Animal Farm", author: "George Orwell", genre: "Fiction", price: 300, published_date: new Date("1945-08-17") }
]);

print("\n✅ Data inserted successfully.");

// ==================================================
// 🔹 TASK 1: Average price of all books
// ==================================================
print("\n1️⃣ Average price of all books:");
db.books.aggregate([
  { $group: { _id: null, averagePrice: { $avg: "$price" } } },
  { $project: { _id: 0, averagePrice: 1 } }
]).forEach(printjson);

// ==================================================
// 🔹 TASK 2: Count of books in each genre
// ==================================================
print("\n2️⃣ Count of books in each genre:");
db.books.aggregate([
  { $group: { _id: "$genre", count: { $sum: 1 } } },
  { $project: { genre: "$_id", count: 1, _id: 0 } },
  { $sort: { count: -1 } }
]).forEach(printjson);

// ==================================================
// 🔹 TASK 3: Most expensive book in each genre
// ==================================================
print("\n3️⃣ Most expensive book per genre:");
db.books.aggregate([
  { $sort: { genre: 1, price: -1 } },
  { $group: {
      _id: "$genre",
      mostExpensiveTitle: { $first: "$title" },
      maxPrice: { $first: "$price" }
  }},
  { $project: { genre: "$_id", mostExpensiveTitle: 1, maxPrice: 1, _id: 0 } }
]).forEach(printjson);

// ==================================================
// 🔹 TASK 4: Author(s) who have written maximum books
// ==================================================
print("\n4️⃣ Author(s) with maximum number of books:");
var authorCounts = db.books.aggregate([
  { $group: { _id: "$author", totalBooks: { $sum: 1 } } },
  { $sort: { totalBooks: -1 } }
]).toArray();

if (authorCounts.length > 0) {
  var maxCount = authorCounts[0].totalBooks;
  authorCounts.forEach(function(a) {
    if (a.totalBooks === maxCount)
      printjson({ author: a._id, totalBooks: a.totalBooks });
  });
} else {
  print("No authors found.");
}

// ==================================================
// 🔹 TASK 5: Sort books by published_date DESC
// ==================================================
print("\n5️⃣ Books sorted by published_date (descending):");
db.books.find().sort({ published_date: -1 }).pretty();

// ==================================================
// 🔹 TASK 6: Sort books by price ASC
// ==================================================
print("\n6️⃣ Books sorted by price (ascending):");
db.books.find().sort({ price: 1 }).pretty();

// ==================================================
// 🔹 TASK 7: Create index on title and describe it
// ==================================================
print("\n7️⃣ Creating index on title...");
db.books.createIndex({ title: 1 });
print("\n🔍 Index Details:");
db.books.getIndexes().forEach(printjson);

print("\n-- Script Completed Successfully --");

✅ Step 3 — Run your file in MongoDB shell

In your MongoDB shell, go to the directory where your file is saved, e.g.:

cd ~/Desktop


Then run:

load("mongodb_aggregation.js")

✅ Step 4 — Observe the output

You’ll see nicely printed sections:

✅ Data inserted successfully.
1️⃣ Average price of all books:
{ "averagePrice" : 545 }

2️⃣ Count of books in each genre:
{ "genre" : "Fiction", "count" : 3 }
{ "genre" : "Sci-Fi", "count" : 3 }
...

3️⃣ Most expensive book per genre:
{ "genre" : "Sci-Fi", "mostExpensiveTitle" : "Foundation", "maxPrice" : 800 }

5️⃣ Books sorted by published_date (descending):
...
7️⃣ Creating index on title...
