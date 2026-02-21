const OutbreakLog = require('../models/OutbreakLog');

const checkNearbyOutbreaks = async (lat, lng, radiusKm = 10) => {
    // Simple geo-fence mock (MongoDB can do this better with $near, but for MVP keep it simple)
    // Converting radius to approximate lat/lng delta
    const latDelta = radiusKm / 111;
    const lngDelta = radiusKm / (111 * Math.cos(lat * Math.PI / 180));

    const outbreaks = await OutbreakLog.find({
        'location.lat': { $gte: lat - latDelta, $lte: lat + latDelta },
        'location.lng': { $gte: lng - lngDelta, $lte: lng + lngDelta },
        reportedAt: { $gte: new Date(Date.now() - 30 * 24 * 60 * 60 * 1000) } // Last 30 days
    });

    return outbreaks;
};

module.exports = { checkNearbyOutbreaks };
