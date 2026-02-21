const express = require('express');
const router = express.Router();
const { saveCard, getCard } = require('../controllers/healthController');

router.post('/save-card', saveCard);
router.get('/get-card/:deviceId', getCard);

module.exports = router;
