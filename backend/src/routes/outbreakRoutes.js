const express = require('express');
const router = express.Router();
const { checkOutbreaks, logOutbreak } = require('../controllers/outbreakController');

router.get('/check', checkOutbreaks);
router.post('/log', logOutbreak);

module.exports = router;
