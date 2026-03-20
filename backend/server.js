const express = require("express");
const cors = require("cors");
const db = require("./db");
const path = require('path');
const fs = require('fs');
const multer = require('multer');

const app = express();
app.use(cors());
app.use(express.json());

// Ensure uploads directory exists
const uploadsDir = path.join(__dirname, 'uploads');
if (!fs.existsSync(uploadsDir)) fs.mkdirSync(uploadsDir, { recursive: true });

// Serve uploaded files
app.use('/uploads', express.static(uploadsDir));

// Multer storage config
const storage = multer.diskStorage({
  destination: function (req, file, cb) {
    cb(null, uploadsDir);
  },
  filename: function (req, file, cb) {
    const unique = Date.now() + '-' + Math.round(Math.random() * 1e9);
    const safe = file.originalname.replace(/[^a-zA-Z0-9.\-_]/g, '_');
    cb(null, unique + '-' + safe);
  }
});
const upload = multer({ storage: storage, limits: { fileSize: 5 * 1024 * 1024 } });

/* Notices API */
// Fetch notices (most recent first)
app.get("/notices", (req, res) => {
  db.query("SELECT id, title, content, type, date, pdf_filename, created_at FROM notices ORDER BY id DESC", (err, result) => {
    if (err) res.status(500).send(err);
    else res.json(result);
  });
});

// Add a notice (supports optional PDF upload)
app.post('/add-notice', upload.single('pdf'), (req, res) => {
  const { title, content, type, date } = req.body;
  const pdf_filename = req.file ? req.file.filename : null;

  const sql = `INSERT INTO notices (title, content, type, date, pdf_filename) VALUES (?, ?, ?, ?, ?)`;
  db.query(sql, [title, content, type, date || null, pdf_filename], (err, result) => {
    if (err) {
      console.error('DB Error:', err);
      return res.status(500).json({ success: false, error: err.message });
    }
    res.json({ success: true, id: result.insertId });
  });
});

/* Complaints API */
// Get all complaints
app.get('/complaints', (req, res) => {
  db.query('SELECT id, ticket_no AS ticketNo, name, village, phone, details, file_name, file_path, created_at FROM complaints ORDER BY id DESC', (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(result);
  });
});

// Add a complaint (supports optional file)
app.post('/complaints', upload.single('file'), (req, res) => {
  const { name, village, phone, details } = req.body;
  const file_name = req.file ? req.file.filename : null;
  const file_path = req.file ? `/uploads/${req.file.filename}` : null;
  const ticket_no = 'TK-' + Date.now().toString().slice(-8);

  const sql = `INSERT INTO complaints (ticket_no, name, village, phone, details, file_name, file_path) VALUES (?, ?, ?, ?, ?, ?, ?)`;
  db.query(sql, [ticket_no, name, village, phone, details, file_name, file_path], (err, result) => {
    if (err) return res.status(500).json({ success: false, error: err.message });
    res.json({ success: true, id: result.insertId, ticketNo: ticket_no });
  });
});

// Delete single complaint
app.delete('/complaints/:id', (req, res) => {
  const id = req.params.id;
  // remove file if exists
  db.query('SELECT file_path FROM complaints WHERE id = ?', [id], (err, rows) => {
    if (err) return res.status(500).json({ error: err.message });
    const filePath = rows[0] && rows[0].file_path ? path.join(__dirname, rows[0].file_path) : null;
    if (filePath && fs.existsSync(filePath)) {
      fs.unlinkSync(filePath);
    }
    db.query('DELETE FROM complaints WHERE id = ?', [id], (err2) => {
      if (err2) return res.status(500).json({ error: err2.message });
      res.json({ success: true });
    });
  });
});

// Delete all complaints
app.delete('/complaints', (req, res) => {
  // Optionally remove files
  db.query('SELECT file_path FROM complaints', (err, rows) => {
    if (!err && rows && rows.length) {
      rows.forEach(r => {
        if (r.file_path) {
          const p = path.join(__dirname, r.file_path);
          if (fs.existsSync(p)) fs.unlinkSync(p);
        }
      });
    }
    db.query('TRUNCATE TABLE complaints', (err2) => {
      if (err2) return res.status(500).json({ error: err2.message });
      res.json({ success: true });
    });
  });
});

/* Members API */
app.get("/members", (req, res) => {
  db.query("SELECT * FROM members", (err, result) => {
    if (err) res.status(500).send(err);
    else res.json(result);
  });
});

/* जन्मपत्र Submissions API */
app.post("/submit-janmapatra", (req, res) => {
  const data = req.body;
  const query = `INSERT INTO janmapatra_submissions 
    (ticket_no, child_name, gender, dob, birth_place, father_name, mother_name, caste, religion, phone, email, preferred_date, submitted_at)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())`;
  
  db.query(query, [
    data.ticketNo, data.childName, data.gender, data.dob, data.place,
    data.father, data.mother, data.caste, data.religion, data.phone, data.email, data.preferredDate
  ], (err, result) => {
    if (err) {
      console.error("DB Error:", err);
      res.status(500).send({ error: err.message });
    } else {
      res.json({ success: true, id: result.insertId });
    }
  });
});

app.get("/janmapatra-submissions", (req, res) => {
  db.query("SELECT * FROM janmapatra_submissions ORDER BY submitted_at DESC", (err, result) => {
    if (err) res.status(500).send(err);
    else res.json(result);
  });
});

/* विवाह नोंदणी Submissions API */
app.post("/submit-vivah", (req, res) => {
  const data = req.body;
  const query = `INSERT INTO vivah_submissions 
    (ticket_no, groom_name, groom_age, groom_dob, groom_religion, groom_caste, groom_profession, groom_address, groom_father, groom_mother,
     bride_name, bride_age, bride_dob, bride_religion, bride_caste, bride_profession, bride_address, bride_father, bride_mother,
     marriage_date, marriage_place, marriage_type, witness1, witness2, registrar, phone, email, preferred_date, submitted_at)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())`;
  
  db.query(query, [
    data.ticketNo, data.groomName, data.groomAge, data.groomDob, data.groomReligion, data.groomCaste, data.groomProfession, data.groomAddress, data.groomFather, data.groomMother,
    data.brideName, data.brideAge, data.brideDob, data.brideReligion, data.brideCaste, data.brideProfession, data.brideAddress, data.brideFather, data.brideMother,
    data.marriageDate, data.marriagePlace, data.marriageType, data.witness1, data.witness2, data.registrar, data.phone, data.email, data.preferredDate
  ], (err, result) => {
    if (err) {
      console.error("DB Error:", err);
      res.status(500).send({ error: err.message });
    } else {
      res.json({ success: true, id: result.insertId });
    }
  });
});

app.get("/vivah-submissions", (req, res) => {
  db.query("SELECT * FROM vivah_submissions ORDER BY submitted_at DESC", (err, result) => {
    if (err) res.status(500).send(err);
    else res.json(result);
  });
});

app.listen(3000, () => {
  console.log("Server running at http://localhost:3000");
});
