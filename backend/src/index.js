const express = require('express');
const cors = require('cors');
const morgan = require('morgan');
const { PORT } = require('./config/env');
const logger = require('./utils/logger');
require('./config/supabase');

// Routes
const aiRoutes = require('./routes/aiRoutes');
const healthRoutes = require('./routes/healthRoutes');
const medicineRoutes = require('./routes/medicineRoutes');
const outbreakRoutes = require('./routes/outbreakRoutes');

const app = express();

// Middleware
app.use(cors());
app.use(express.json());
app.use(morgan('dev'));

// Route Handlers
app.use('/api/ai', aiRoutes);
app.use('/api/health', healthRoutes);
app.use('/api/medicine', medicineRoutes);
app.use('/api/outbreak', outbreakRoutes);

// Health Check
app.get('/health', (req, res) => res.send('Aarogya Saathi Backend is pulse-checking OK!'));

app.listen(PORT, () => {
    logger.info(`Server running on port ${PORT}`);
});
