const supabase = require('../config/supabase');

exports.saveCard = async (req, res) => {
    try {
        const { deviceId, ...cardData } = req.body;
        const { data, error } = await supabase
            .from('health_cards')
            .upsert({ deviceId, ...cardData, syncAt: new Date() })
            .select();

        if (error) throw error;
        res.status(200).json({ success: true, data: data[0] });
    } catch (error) {
        res.status(500).json({ success: false, error: error.message });
    }
};

exports.getCard = async (req, res) => {
    try {
        const { data, error } = await supabase
            .from('health_cards')
            .select()
            .eq('deviceId', req.params.deviceId)
            .single();

        if (error && error.code !== 'PGRST116') throw error; // PGRST116 is 'no rows found'
        if (!data) return res.status(404).json({ success: false, message: 'Card not found' });
        res.status(200).json({ success: true, data });
    } catch (error) {
        res.status(500).json({ success: false, error: error.message });
    }
};
