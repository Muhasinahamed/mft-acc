const functions = require('firebase-functions');
const admin = require('firebase-admin');
const nodemailer = require('nodemailer');

admin.initializeApp();

// Email Configuration
const transporter = nodemailer.createTransporter({
  service: 'gmail',
  auth: {
    user: functions.config().email.user,
    pass: functions.config().email.pass
  }
});

// Trigger when new contact message is created
exports.sendContactNotification = functions.firestore
  .document('contact_messages/{messageId}')
  .onCreate(async (snap, context) => {
    const messageData = snap.data();
    
    // Send notification email to admin
    const mailOptions = {
      from: functions.config().email.user,
      to: 'admin@mftaccounting.com',
      subject: 'New Contact Message - MFT Accounting',
      html: `
        <h2>New Contact Message</h2>
        <p><strong>Name:</strong> ${messageData.name}</p>
        <p><strong>Email:</strong> ${messageData.email}</p>
        <p><strong>Phone:</strong> ${messageData.phone || 'N/A'}</p>
        <p><strong>Company:</strong> ${messageData.company || 'N/A'}</p>
        <p><strong>Service:</strong> ${messageData.service || 'N/A'}</p>
        <p><strong>Message:</strong></p>
        <p>${messageData.message}</p>
      `
    };
    
    try {
      await transporter.sendMail(mailOptions);
      console.log('Contact notification sent');
    } catch (error) {
      console.error('Error sending email:', error);
    }
  });

// Auto-reply to contact form
exports.sendAutoReply = functions.firestore
  .document('contact_messages/{messageId}')
  .onCreate(async (snap, context) => {
    const messageData = snap.data();
    
    const mailOptions = {
      from: functions.config().email.user,
      to: messageData.email,
      subject: 'Thank you for contacting MFT Accounting',
      html: `
        <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
          <h2 style="color: #2196F3;">Thank you for your inquiry!</h2>
          <p>Dear ${messageData.name},</p>
          <p>Thank you for contacting MFT Accounting. We have received your message and will get back to you within 24 hours.</p>
          <p>In the meantime, feel free to browse our services on our website or call us directly at +1 (555) 123-4567.</p>
          <br>
          <p>Best regards,</p>
          <p>The MFT Accounting Team</p>
          <hr>
          <p style="font-size: 12px; color: #666;">
            MFT Accounting<br>
            123 Business Ave, Suite 100<br>
            City, State 12345<br>
            Phone: +1 (555) 123-4567<br>
            Email: info@mftaccounting.com
          </p>
        </div>
      `
    };
    
    try {
      await transporter.sendMail(mailOptions);
      console.log('Auto-reply sent');
    } catch (error) {
      console.error('Error sending auto-reply:', error);
    }
  });

// Scheduled backup function
exports.scheduledBackup = functions.pubsub
  .schedule('0 2 * * *') // Daily at 2 AM
  .timeZone('America/New_York')
  .onRun(async (context) => {
    console.log('Starting scheduled backup...');
    
    try {
      const collections = ['site_content', 'contact_messages'];
      const backupData = {};
      
      for (const collection of collections) {
        const snapshot = await admin.firestore()
          .collection(collection)
          .get();
        
        backupData[collection] = snapshot.docs.map(doc => ({
          id: doc.id,
          data: doc.data()
        }));
      }
      
      // Save backup to Firestore
      await admin.firestore()
        .collection('backups')
        .doc(`backup_${Date.now()}`)
        .set({
          timestamp: admin.firestore.FieldValue.serverTimestamp(),
          data: backupData
        });
      
      console.log('Backup completed successfully');
    } catch (error) {
      console.error('Backup failed:', error);
    }
  });

// Analytics function
exports.trackPageView = functions.https.onCall(async (data, context) => {
  try {
    await admin.firestore()
      .collection('analytics')
      .doc('page_views')
      .set({
        [data.page]: admin.firestore.FieldValue.increment(1),
        lastUpdated: admin.firestore.FieldValue.serverTimestamp()
      }, { merge: true });
    
    return { success: true };
  } catch (error) {
    console.error('Error tracking page view:', error);
    throw new functions.https.HttpsError('internal', 'Failed to track page view');
  }
});