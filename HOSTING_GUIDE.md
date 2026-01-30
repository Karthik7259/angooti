# Angooti Booking System - Hosting Guide

## Quick Start Options

### Option 1: Free Hosting (Best for Testing)

#### **GitHub Pages** (Recommended - Free)
1. Create a GitHub account at https://github.com
2. Create a new repository named `angooti-booking`
3. Upload your files (index.html, payment.html, success.html) to the repository
4. Go to Settings → Pages
5. Select "main" branch as source
6. Your site will be live at: `https://yourusername.github.io/angooti-booking/`

**Pros:** Free, easy, version control
**Cons:** Static files only (no backend for payment verification)

#### **Vercel** (Recommended)
1. Go to https://vercel.com
2. Sign up with GitHub
3. Click "New Project"
4. Import your GitHub repository
5. Deploy automatically
6. Your site will be live at: `https://your-project.vercel.app/`

**Pros:** Fast, free, automatic deployments
**Cons:** Static files only

#### **Netlify** (Simple)
1. Go to https://netlify.com
2. Click "Add new site" → "Deploy manually"
3. Drag and drop your project folder
4. Your site will be live instantly
5. Custom domain available

**Pros:** Drag-and-drop, fast CDN
**Cons:** Limited features in free tier

---

### Option 2: Paid Hosting (Production Ready)

#### **Bluehost** ($2.95-$12.99/month)
1. Go to https://www.bluehost.com
2. Choose a plan
3. Follow setup wizard
4. Use FTP (FileZilla) to upload files to `public_html` folder
5. Domain included

#### **GoDaddy** ($3.99-$8.99/month)
1. Go to https://www.godaddy.com
2. Register domain
3. Get hosting plan
4. Upload via File Manager or FTP
5. Setup complete

#### **HostGator** ($2.75-$5.95/month)
1. Go to https://www.hostgator.com
2. Choose plan
3. Provide domain
4. Upload via cPanel File Manager
5. Go live

---

## IMPORTANT: Backend Integration Required

For **payment verification**, you need a backend server:

### Backend Stack Options:

#### **Option A: Node.js + Express** (Recommended)
```bash
# Install Node.js from nodejs.org
npm init -y
npm install express razorpay dotenv cors
```

Create `server.js`:
```javascript
const express = require('express');
const Razorpay = require('razorpay');
const crypto = require('crypto');
require('dotenv').config();

const app = express();
app.use(express.json());

const razorpay = new Razorpay({
  key_id: process.env.RAZORPAY_KEY_ID,
  key_secret: process.env.RAZORPAY_KEY_SECRET
});

// Verify payment signature
app.post('/api/verify-payment', (req, res) => {
  const { razorpay_payment_id, razorpay_order_id, razorpay_signature } = req.body;
  
  const body = razorpay_order_id + "|" + razorpay_payment_id;
  const expectedSignature = crypto
    .createHmac('sha256', process.env.RAZORPAY_KEY_SECRET)
    .update(body.toString())
    .digest('hex');

  if (expectedSignature === razorpay_signature) {
    res.json({ success: true });
  } else {
    res.json({ success: false });
  }
});

app.listen(3000, () => console.log('Server running on port 3000'));
```

#### **Option B: Python + Flask**
```bash
pip install flask razorpay python-dotenv
```

#### **Option C: PHP**
```php
<?php
require 'vendor/autoload.php';
$api = new Razorpay\Api\Api($key, $secret);
// Verify payment
$api->payment->fetch($payment_id)->verify($signature);
?>
```

---

## Complete Hosting Steps

### Step 1: Update payment.html with API calls

```javascript
// In payment.html, replace the Razorpay key with environment variable
const RAZORPAY_KEY_ID = 'YOUR_RAZORPAY_KEY_ID';

// After successful payment, verify on backend:
function verifyPayment(paymentData) {
  fetch('https://your-backend.com/api/verify-payment', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(paymentData)
  })
  .then(res => res.json())
  .then(data => {
    if (data.success) {
      window.location.href = 'success.html';
    } else {
      alert('Payment verification failed');
    }
  });
}
```

### Step 2: Deploy Frontend

Choose one of these:
- **GitHub Pages** (easiest for testing)
- **Vercel** (fast, automatic)
- **Netlify** (user-friendly)

### Step 3: Deploy Backend

#### Deploy Node.js Backend:

**To Heroku (Free with limitations):**
```bash
npm install -g heroku-cli
heroku login
heroku create your-app-name
git push heroku main
```

**To Railway (Easy):**
1. Go to https://railway.app
2. Connect GitHub
3. Deploy automatically
4. Get live URL

**To Render (Free tier):**
1. Go to https://render.com
2. Create new Web Service
3. Connect GitHub
4. Deploy

#### Create .env file (for backend):
```
RAZORPAY_KEY_ID=your_key_id
RAZORPAY_KEY_SECRET=your_key_secret
NODE_ENV=production
```

---

## Quick Deployment Checklist

- [ ] Add your Razorpay Key ID to payment.html
- [ ] Create backend for payment verification
- [ ] Set up environment variables
- [ ] Test locally first
- [ ] Deploy frontend (GitHub Pages / Vercel / Netlify)
- [ ] Deploy backend (Heroku / Railway / Render)
- [ ] Update payment.html with backend URL
- [ ] Test payment flow end-to-end

---

## Recommended Setup (Production Ready)

1. **Frontend:** Vercel (fastest, free, automatic)
2. **Backend:** Railway (easy, affordable)
3. **Database:** MongoDB Atlas (free tier available)
4. **Domain:** Buy from GoDaddy or Namecheap ($10-15/year)

**Total Monthly Cost:** $0-20 USD

---

## Testing Locally First

### Start a Local Server:

**Python (built-in):**
```bash
cd d:\angooti
python -m http.server 8000
# Visit: http://localhost:8000
```

**Node.js:**
```bash
npm install -g http-server
http-server
# Visit: http://localhost:8080
```

**Live Server (VS Code):**
1. Install "Live Server" extension
2. Right-click index.html
3. "Open with Live Server"

---

## Domain Connection

After deploying to Vercel/Netlify:

1. Buy domain from GoDaddy/Namecheap
2. Go to domain DNS settings
3. Add CNAME record pointing to your hosting provider
4. Wait 24-48 hours for propagation
5. Your site goes live at your custom domain!

---

## Support & Next Steps

1. **For Razorpay help:** https://razorpay.com/docs/
2. **For hosting issues:** Contact provider support
3. **For backend integration:** Use code examples above

Good luck! 🚀
