const express = require('express');
const router = express.Router();
const { submitContact, getContacts, updateContactStatus } = require('../controllers/contactController');
const { authMiddleware } = require('../middleware/authMiddleware');

// Public route - anyone can submit contact form
router.post('/', submitContact);

// Protected routes - only admins can access
router.get('/', authMiddleware, getContacts);
router.put('/:id/status', authMiddleware, updateContactStatus);

module.exports = router;


