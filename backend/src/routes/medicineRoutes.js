const express = require('express');
const router = express.Router();
const { interpretMedicine } = require('../controllers/medicineController');

router.post('/ocr-interpret', interpretMedicine);

module.exports = router;
