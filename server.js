const express = require('express');
const Razorpay = require('razorpay');
const crypto = require('crypto');
const cors = require('cors');
const fetch = require('node-fetch');
require('dotenv').config();

const app = express();

// Middleware
app.use(cors());
app.use(express.json());

// Initialize Razorpay
const razorpay = new Razorpay({
  key_id: process.env.RAZORPAY_KEY_ID,
  key_secret: process.env.RAZORPAY_KEY_SECRET
});

// Routes

/**
 * Health check endpoint
 */
app.get('/api/health', (req, res) => {
  res.json({ status: 'Server is running' });
});

/**
 * Verify payment signature
 * POST /api/verify-payment
 */
app.post('/api/verify-payment', (req, res) => {
  try {
    const { razorpay_payment_id, razorpay_order_id, razorpay_signature } = req.body;

    // Validate inputs
    if (!razorpay_payment_id || !razorpay_order_id || !razorpay_signature) {
      return res.status(400).json({ 
        success: false, 
        message: 'Missing required fields' 
      });
    }

    // Create signature
    const body = razorpay_order_id + "|" + razorpay_payment_id;
    const expectedSignature = crypto
      .createHmac('sha256', process.env.RAZORPAY_KEY_SECRET)
      .update(body.toString())
      .digest('hex');

    // Compare signatures
    const isValidSignature = expectedSignature === razorpay_signature;

    if (isValidSignature) {
      // Payment verified - save to database here
      console.log('Payment verified:', razorpay_payment_id);
      
      res.json({ 
        success: true, 
        message: 'Payment verified successfully',
        payment_id: razorpay_payment_id
      });
    } else {
      res.status(400).json({ 
        success: false, 
        message: 'Invalid signature' 
      });
    }
  } catch (error) {
    console.error('Verification error:', error);
    res.status(500).json({ 
      success: false, 
      message: 'Internal server error' 
    });
  }
});

/**
 * Send confirmation email
 * POST /api/send-confirmation
 */
app.post('/api/send-confirmation', (req, res) => {
  try {
    const { email, bookingData, confirmationNumber } = req.body;

    // Validate email
    if (!email || !bookingData) {
      return res.status(400).json({ 
        success: false, 
        message: 'Missing email or booking data' 
      });
    }

    // TODO: Integrate email service (Nodemailer, SendGrid, etc.)
    console.log('Sending confirmation email to:', email);
    console.log('Booking:', bookingData);

    // For now, just log it
    res.json({ 
      success: true, 
      message: 'Confirmation email sent',
      email: email
    });
  } catch (error) {
    console.error('Email error:', error);
    res.status(500).json({ 
      success: false, 
      message: 'Failed to send email' 
    });
  }
});

/**
 * Send WhatsApp booking details
 * POST /api/send-whatsapp
 */
app.post('/api/send-whatsapp', async (req, res) => {
  try {
    const { phone, customer, booking, confirmationNumber } = req.body;

    if (!phone || !booking) {
      return res.status(400).json({
        success: false,
        message: 'Missing phone or booking data'
      });
    }

    const token = process.env.WHATSAPP_TOKEN;
    const phoneNumberId = process.env.WHATSAPP_PHONE_NUMBER_ID;
    const apiVersion = process.env.WHATSAPP_API_VERSION || 'v19.0';

    if (!token || !phoneNumberId) {
      return res.status(500).json({
        success: false,
        message: 'WhatsApp credentials not configured'
      });
    }

    const message = [
      'Angooti Booking Confirmed ✅',
      '',
      `Confirmation: ${confirmationNumber || 'N/A'}`,
      `Experience: ${booking.title || 'N/A'}`,
      `Date: ${booking.date || 'N/A'}`,
      `Time: ${booking.time || 'N/A'}`,
      `Duration: ${booking.duration || 'N/A'}`,
      `Amount: ₹${Number(booking.amount || 0).toLocaleString('en-IN')}`,
      '',
      `Name: ${customer?.name || 'Guest'}`,
      `Email: ${customer?.email || 'N/A'}`,
      '',
      'Thank you for choosing Angooti!'
    ].join('\n');

    const response = await fetch(`https://graph.facebook.com/${apiVersion}/${phoneNumberId}/messages`, {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${token}`,
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        messaging_product: 'whatsapp',
        to: phone,
        type: 'text',
        text: { body: message }
      })
    });

    const data = await response.json();

    if (!response.ok) {
      return res.status(response.status).json({
        success: false,
        message: 'WhatsApp send failed',
        error: data
      });
    }

    res.json({
      success: true,
      message: 'WhatsApp message sent',
      data
    });
  } catch (error) {
    console.error('WhatsApp error:', error);
    res.status(500).json({
      success: false,
      message: 'Failed to send WhatsApp message'
    });
  }
});

/**
 * Get booking details
 * POST /api/save-booking
 */
app.post('/api/save-booking', (req, res) => {
  try {
    const { bookingData, paymentData } = req.body;

    if (!bookingData || !paymentData) {
      return res.status(400).json({ 
        success: false, 
        message: 'Missing booking or payment data' 
      });
    }

    // TODO: Save to database (MongoDB, PostgreSQL, etc.)
    const bookingId = 'BOOK' + Date.now();
    
    console.log('Saving booking:', bookingId);
    console.log('Data:', { bookingData, paymentData });

    res.json({ 
      success: true, 
      message: 'Booking saved',
      booking_id: bookingId
    });
  } catch (error) {
    console.error('Database error:', error);
    res.status(500).json({ 
      success: false, 
      message: 'Failed to save booking' 
    });
  }
});

// Error handling middleware
app.use((err, req, res, next) => {
  console.error('Error:', err);
  res.status(500).json({ 
    success: false, 
    message: 'Internal server error' 
  });
});

// Start server
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`\n🚀 Angooti Booking Server running on port ${PORT}`);
  console.log(`📍 Visit: http://localhost:${PORT}`);
  console.log(`✅ API Health: http://localhost:${PORT}/api/health\n`);
});
