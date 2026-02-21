const { checkNearbyOutbreaks } = require('../services/outbreakEngine');
const supabase = require('../config/supabase');

exports.checkOutbreaks = async (req, res) => {
    try {
        const { lat, lng } = req.query;
        const outbreaks = await checkNearbyOutbreaks(parseFloat(lat), parseFloat(lng));
        res.status(200).json({ success: true, data: outbreaks });
    } catch (error) {
        res.status(500).json({ success: false, error: error.message });
    }
};

exports.logOutbreak = async (req, res) => {
    try {
        const { data, error } = await supabase
            .from('outbreak_logs')
            .insert([req.body])
            .select();

        if (error) throw error;
        res.status(201).json({ success: true, data: data[0] });
    } catch (error) {
        res.status(500).json({ success: false, error: error.message });
    }
};
