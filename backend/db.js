const mysql = require("mysql2");

const db = mysql.createConnection({
  host: "localhost",      // MUST be localhost
  user: "root",           // correct
  password: "root",       // 🔥 EXACT password from screenshot
  database: "grampanchyat",
  port: 3407              // 🔥 from Workbench
});

db.connect(err => {
  if (err) {
    console.error("❌ DB connection failed:", err);
  } else {
    console.log("✅ MySQL connected successfully");
  }
});

module.exports = db;
