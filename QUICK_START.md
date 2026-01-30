# Quick Start - Deploy in 5 Minutes

## 🚀 Fastest Way to Go Live

### Step 1: Deploy Frontend (2 minutes)

#### Option A: Vercel (Recommended)
```bash
# Install Vercel CLI
npm install -g vercel

# From your project directory
cd d:\angooti
vercel

# Follow prompts and your site is live!
# You'll get a URL like: https://angooti-booking.vercel.app
```

#### Option B: Netlify
```bash
# Install Netlify CLI
npm install -g netlify-cli

# Deploy
cd d:\angooti
netlify deploy

# Drag and drop your files, done!
```

#### Option C: GitHub Pages
```bash
# Create GitHub repo
# Upload files to github.com/yourusername/angooti

# Go to Settings → Pages → Select main branch
# Your site: https://yourusername.github.io/angooti/
```

### Step 2: Deploy Backend (2 minutes)

#### Using Railway (Easiest)

1. Go to https://railway.app
2. Click "New Project"
3. Click "Deploy from GitHub"
4. Select your angooti repository
5. Railway auto-detects `server.js` and `package.json`
6. Add environment variables:
   - `RAZORPAY_KEY_ID`
   - `RAZORPAY_KEY_SECRET`
7. Click Deploy!
8. Get your backend URL from Railway dashboard

### Step 3: Connect Backend to Frontend (1 minute)

Update `payment.html`:
```javascript
// Line ~205 - Replace this:
const BACKEND_URL = 'https://your-railway-url.railway.app';

// Update verifyPayment function:
function verifyPayment(paymentData) {
  fetch(`${BACKEND_URL}/api/verify-payment`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(paymentData)
  })
  .then(res => res.json())
  .then(data => {
    if (data.success) {
      window.location.href = 'success.html';
    }
  });
}
```

---

## 📋 Your Deployment Checklist

### Before Deploying
- [ ] Add Razorpay Key ID to `payment.html`
- [ ] Create `.env` file with Razorpay credentials
- [ ] Test locally with `python -m http.server 8000`
- [ ] Test payment flow (use Razorpay test cards)

### Deployment
- [ ] Deploy frontend to Vercel/Netlify
- [ ] Deploy backend to Railway
- [ ] Connect frontend to backend URL
- [ ] Test live payment flow
- [ ] Get custom domain (optional)

### After Deployment
- [ ] Verify all pages load
- [ ] Test booking flow end-to-end
- [ ] Test payment with Razorpay test card
- [ ] Check success page and ticket download
- [ ] Monitor logs for errors

---

## 🔑 Get Your Keys

### Razorpay Keys

1. Go to https://dashboard.razorpay.com/
2. Login
3. Settings → API Keys
4. Copy test keys (for testing)

**Test Card:**
- Number: 4111 1111 1111 1111
- Expiry: Any future date
- CVV: Any 3 digits

---

## 📱 What You'll Have After Deployment

✅ Booking website live at: `https://your-domain.com`
✅ Workshop selection with calendar
✅ Secure Razorpay payment
✅ Confirmation tickets
✅ Professional Angooti design

---

## 💰 Monthly Costs

| Service | Cost |
|---------|------|
| Vercel | FREE |
| Railway | $5-10 |
| Domain | $10-15/year |
| **Total** | **FREE - $10/month** |

---

## 🆘 Troubleshooting

### "Payment verification failed"
- Check Razorpay key in `.env`
- Verify backend is running
- Check browser console for errors

### "Backend URL not responding"
- Verify Railway deployment succeeded
- Check environment variables are set
- Restart Railway deployment

### "Page not loading"
- Check Vercel/Netlify deployment
- Clear browser cache
- Check console for errors (F12)

---

## 📞 Support Resources

- **Vercel Help:** https://vercel.com/docs
- **Railway Help:** https://docs.railway.app
- **Razorpay Help:** https://razorpay.com/docs/
- **Express.js:** https://expressjs.com/

---

## 🎉 Success!

Once deployed:
1. Visit your live URL
2. Select a workshop
3. Book a date and time
4. Complete payment with test card
5. Download confirmation ticket

You're live! 🚀

---

## Next Steps

1. **Switch to Live Keys:** Get Razorpay live keys when ready
2. **Add Email Notifications:** Integrate email service
3. **Add Database:** Store bookings permanently
4. **Analytics:** Add Google Analytics
5. **Custom Domain:** Connect your domain

Questions? Refer to HOSTING_GUIDE.md or BACKEND_SETUP.md!
