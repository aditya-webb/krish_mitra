
const functions = require('firebase-functions');
const admin = require('firebase-admin');
admin.initializeApp();

// Trigger when a new sensor log is added
exports.computeQuality = functions.database
  .ref('/farms/{farmId}/sensor_logs/{timestamp}')
  .onCreate(async (snap, context) => {

    const farmId = context.params.farmId;
    const db = admin.database();

    // --- STEP 1: Get last 30 days data ---
    const thirtyDaysAgo = Date.now() - (30 * 24 * 60 * 60 * 1000);

    const logsSnap = await db
      .ref(`/farms/${farmId}/sensor_logs`)
      .orderByKey()
      .startAt(String(thirtyDaysAgo))
      .once('value');

    const logs = Object.values(logsSnap.val() || {});
    if (logs.length === 0) return null;

    // --- STEP 2: Calculate stats ---
    const avgMoisture = logs.reduce((sum, l) => sum + l.moisture, 0) / logs.length;

    const heatDays = logs.filter(l => l.temp > 40).length;

    const hasDisease = logs.some(l => l.disease_flag !== 'Healthy');

    const leachCount = logs.filter(l => l.moisture > 800 && l.salinity < 300).length;
    const isLeaching = leachCount > 3;

    // --- STEP 3: Decision logic ---
    let quality = 'Excellent';
    let command = 'All conditions optimal. Maintain current practices.';

    if (hasDisease) {
      quality = 'Average';
      command = 'Disease detected. Isolate affected plants and apply recommended fungicide.';
    } 
    else if (heatDays > 5) {
      quality = 'Good';
      command = 'Heat stress detected for 5+ days. Increase irrigation frequency.';
    } 
    else if (isLeaching) {
      quality = 'Good';
      command = 'Leaching detected. Reduce irrigation and apply fertiliser.';
    }

    // --- STEP 4: Save result ---
    await db.ref(`/farms/${farmId}/quality`).set({
      score: quality,
      command: command,
      updatedAt: Date.now(),
    });

    await db.ref(`/farms/${farmId}/latest/command`).set(command);

    console.log(`Farm ${farmId}: Quality = ${quality}`);
    return null;
  });