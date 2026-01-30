# Angooti Booking System - Backend

Express.js backend for Razorpay payment verification and booking management.

## Setup Instructions

### 1. Install Dependencies

```bash
npm install
```

### 2. Create .env file

Create a `.env` file in the root directory:

```env
# Server
PORT=3000
NODE_ENV=development

# Razorpay
RAZORPAY_KEY_ID=rzp_test_xxxxxxxxxxxxx
RAZORPAY_KEY_SECRET=xxxxxxxxxxxxx

# Database (optional)
MONGODB_URI=mongodb+srv://user:password@cluster.mongodb.net/angooti

# Email (optional)
GMAIL_USER=your@gmail.com
GMAIL_PASSWORD=your_app_password
```

### 3. Get Razorpay Credentials

1. Go to https://dashboard.razorpay.com/
2. Login to your account
3. Navigate to Settings → API Keys
4. Copy **Key ID** and **Key Secret**
5. Paste in `.env` file

### 4. Run Locally

```bash
npm start
```

Server will run on: `http://localhost:3000`

Check health: `http://localhost:3000/api/health`

### 5. Development Mode (with auto-reload)

```bash
npm run dev
```

## API Endpoints

### POST `/api/verify-payment`

Verify Razorpay payment signature

**Request:**
```json
{
  "razorpay_payment_id": "pay_xxx",
  "razorpay_order_id": "order_xxx",
  "razorpay_signature": "signature_xxx"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Payment verified successfully",
  "payment_id": "pay_xxx"
}
```

### POST `/api/save-booking`

Save booking to database

**Request:**
```json
{
  "bookingData": {
    "workshop_id": 1,
    "date": "2026-02-15",
    "time": "09:00 AM"
  },
  "paymentData": {
    "amount": 10500,
    "payment_id": "pay_xxx"
  }
}
```

### POST `/api/send-confirmation`

Send confirmation email

**Request:**
```json
{
  "email": "user@example.com",
  "bookingData": { /* booking details */ },
  "confirmationNumber": "EXP12345678"
}
```

---

## Deploy to Cloud

### Option 1: Railway.app (Recommended)

1. Go to https://railway.app
2. Create new project
3. Connect GitHub repo
4. Add environment variables from `.env`
5. Deploy automatically

### Option 2: Heroku

```bash
npm install -g heroku-cli
heroku login
heroku create your-app-name
git push heroku main
heroku config:set RAZORPAY_KEY_ID=xxx
```

### Option 3: Render.com

1. Go to https://render.com
2. Create Web Service
3. Connect GitHub
4. Set environment variables
5. Deploy

---

## Integration with Frontend

Update `payment.html`:

```javascript
// Replace static verification with API call
const BACKEND_URL = 'https://your-backend.com';

function verifyPayment(paymentData) {
  fetch(`${BACKEND_URL}/api/verify-payment`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(paymentData)
  })
  .then(res => res.json())
  .then(data => {
    if (data.success) {
      // Save booking
      saveBooking();
      // Redirect to success
      window.location.href = 'success.html';
    } else {
      alert('Payment verification failed');
    }
  });
}

function saveBooking() {
  const bookingData = JSON.parse(sessionStorage.getItem('bookingData'));
  const paymentResult = JSON.parse(sessionStorage.getItem('paymentResult'));

  fetch(`${BACKEND_URL}/api/save-booking`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ bookingData, paymentData: paymentResult.payment })
  });
}
```

---

## Database Integration

### MongoDB Setup

1. Create account at https://mongodb.com
2. Create free cluster
3. Get connection string
4. Add to `.env` as `MONGODB_URI`
5. Install mongoose: `npm install mongoose`

Add to `server.js`:
```javascript
const mongoose = require('mongoose');

mongoose.connect(process.env.MONGODB_URI, {
  useNewUrlParser: true,
  useUnifiedTopology: true
});
```

---

## Email Integration

### Using Nodemailer with Gmail

1. Enable 2-factor authentication in Gmail
2. Generate app password
3. Add to `.env`

```javascript
const nodemailer = require('nodemailer');

const transporter = nodemailer.createTransport({
  service: 'gmail',
  auth: {
    user: process.env.GMAIL_USER,
    pass: process.env.GMAIL_PASSWORD
  }
});

app.post('/api/send-confirmation', async (req, res) => {
  const mailOptions = {
    from: process.env.GMAIL_USER,
    to: req.body.email,
    subject: 'Angooti - Booking Confirmation',
    html: `<h1>Your booking is confirmed!</h1>`
  };

  transporter.sendMail(mailOptions, (err, info) => {
    if (err) return res.json({ success: false });
    res.json({ success: true });
  });
});
```

---

## Security Best Practices

- ✅ Never expose `RAZORPAY_KEY_SECRET` in frontend
- ✅ Always verify signatures on backend
- ✅ Use HTTPS in production
- ✅ Rate limit API endpoints
- ✅ Validate all inputs
- ✅ Use environment variables for secrets

---

## Support

For issues, check:
- Razorpay docs: https://razorpay.com/docs/
- Express docs: https://expressjs.com/
- Node.js docs: https://nodejs.org/docs/

Good luck! 🚀
