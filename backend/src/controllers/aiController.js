const { analyzeSymptoms } = require('../services/aiEngine');
const SymptomLog = require('../models/SymptomLog');

exports.checkSymptoms = async (req, res) => {
    try {
        const { symptoms, deviceId, location } = req.body;
        const analysis = await analyzeSymptoms(symptoms);

        // Log for outbreak detection
        await SymptomLog.create({
            deviceId,
            symptoms,
            aiResponse: analysis,
            location
        });

        res.status(200).json({ success: true, data: analysis });
    } catch (error) {
        res.status(500).json({ success: false, error: error.message });
    }
};
