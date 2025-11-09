🧩 PRACTICAL: MongoDB MapReduce (Problem 6)
🎯 Goal:

Find the total amount spent by each customer using MongoDB’s MapReduce.

🧠 Step-by-Step for Ubuntu
🪟 STEP 1: Open your Mongo shell

In Ubuntu terminal, type:

mongosh


If MongoDB is installed correctly, you’ll see something like:

test> 

🧱 STEP 2: Create / Switch to a database

Type this inside the Mongo shell:

use retailDB


Output:

switched to db retailDB

🧾 STEP 3: Insert sample customer data

Now paste this full block into the Mongo shell:

db.customer.deleteMany({});

db.customer.insertMany([
  { cid: 101, cname: "Alice", amount: 500, product_name: "Laptop" },
  { cid: 101, cname: "Alice", amount: 200, product_name: "Mouse" },
  { cid: 102, cname: "Bob", amount: 800, product_name: "Tablet" },
  { cid: 103, cname: "Charlie", amount: 300, product_name: "Keyboard" },
  { cid: 102, cname: "Bob", amount: 100, product_name: "Charger" },
  { cid: 103, cname: "Charlie", amount: 700, product_name: "Monitor" },
  { cid: 104, cname: "David", amount: 150, product_name: "Cable" },
  { cid: 104, cname: "David", amount: 350, product_name: "Headphones" }
]);


You should see:

{ acknowledged: true, insertedIds: ... }

🧮 STEP 4: Define the MapReduce functions

Now paste this code block:

// Map function
var mapFunction = function() {
  emit(this.cname, this.amount);
};

// Reduce function
var reduceFunction = function(key, values) {
  return Array.sum(values);
};

⚙️ STEP 5: Run the MapReduce operation
db.customer.mapReduce(
  mapFunction,
  reduceFunction,
  { out: "customer_total_spending" }
);


If successful, MongoDB will say:

{
  result: "customer_total_spending",
  timeMillis: ...,
  counts: { input: 8, emit: 8, reduce: 4, output: 4 },
  ok: 1
}

📊 STEP 6: View the summarized report
db.customer_total_spending.find().pretty();


✅ Expected Output:

{
  "_id": "Alice",
  "value": 700
}
{
  "_id": "Bob",
  "value": 900
}
{
  "_id": "Charlie",
  "value": 1000
}
{
  "_id": "David",
  "value": 500
}

✅ Optional: Save it as a Script File

If your instructor told you to “run from file”, follow these:

Open editor:

gedit mapreduce_customer.js


Paste this full code inside:

use retailDB;

db.customer.deleteMany({});

db.customer.insertMany([
  { cid: 101, cname: "Alice", amount: 500, product_name: "Laptop" },
  { cid: 101, cname: "Alice", amount: 200, product_name: "Mouse" },
  { cid: 102, cname: "Bob", amount: 800, product_name: "Tablet" },
  { cid: 103, cname: "Charlie", amount: 300, product_name: "Keyboard" },
  { cid: 102, cname: "Bob", amount: 100, product_name: "Charger" },
  { cid: 103, cname: "Charlie", amount: 700, product_name: "Monitor" },
  { cid: 104, cname: "David", amount: 150, product_name: "Cable" },
  { cid: 104, cname: "David", amount: 350, product_name: "Headphones" }
]);

var mapFunction = function() {
  emit(this.cname, this.amount);
};

var reduceFunction = function(key, values) {
  return Array.sum(values);
};

db.customer.mapReduce(
  mapFunction,
  reduceFunction,
  { out: "customer_total_spending" }
);

print("\n--- Total amount spent by each customer ---\n");
db.customer_total_spending.find().pretty();
print("\n--- Script Completed ---\n");


Save it and run in terminal:

mongosh mapreduce_customer.js