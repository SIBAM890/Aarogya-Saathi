const { createClient } = require('@supabase/supabase-js');
const { SUPABASE_URL, SUPABASE_ANON_KEY } = require('./env');
const logger = require('../utils/logger');

if (!SUPABASE_URL || !SUPABASE_ANON_KEY) {
    logger.warn('Supabase credentials are missing!');
}

const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

logger.info('Supabase Client Initialized');

module.exports = supabase;
