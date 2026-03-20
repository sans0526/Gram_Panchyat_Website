# Admin Dashboard Setup Guide

## Database Setup

1. Open MySQL Workbench or MySQL CLI
2. Run the SQL commands from `backend/setup.sql`:

```sql
-- Copy and paste the contents of setup.sql into MySQL
```

This will create two tables:
- `janmapatra_submissions` - Birth certificate applications
- `vivah_submissions` - Marriage registration applications

## Backend Server

1. Install dependencies:
```bash
cd backend
npm install
```

2. Start the server:
```bash
node server.js
```

The server will run on `http://localhost:3000`

## Access Admin Dashboard

1. Go to: `http://localhost/admin-dashboard.html`
2. The dashboard displays all form submissions in real-time
3. Click "पाहा" (View) button to see full application details
4. Use "प्रिंट करा" (Print) to download/print details

## Features

### जन्मपत्र (Birth Certificate)
- Track all birth certificate applications
- View detailed birth information
- See applicant contact details
- Track submission dates

### विवाह नोंदणी (Marriage Registration)
- Monitor marriage registration applications  
- View groom and bride details
- Track witness information
- See preferred appointment dates

### Dashboard Stats
- Total applications count
- Birth applications count
- Marriage applications count
- Real-time data updates

## File Structure

```
backend/
├── server.js          - Express server with APIs
├── db.js              - MySQL database configuration
├── package.json       - Dependencies
└── setup.sql          - Database table creation

admin-dashboard.html   - Admin interface
janmapatra.html       - Birth certificate form
vivah-nodani.html     - Marriage registration form
```

## API Endpoints

### GET /janmapatra-submissions
Returns all birth certificate submissions

### POST /submit-janmapatra
Submit new birth certificate application

### GET /vivah-submissions
Returns all marriage registration submissions

### POST /submit-vivah
Submit new marriage registration application
