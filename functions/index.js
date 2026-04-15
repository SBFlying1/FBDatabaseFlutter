/**
 * Import function triggers from their respective submodules:
 *
 * const {onCall} = require("firebase-functions/v2/https");
 * const {onDocumentWritten} = require("firebase-functions/v2/firestore");
 *
 * See a full list of supported triggers at https://firebase.google.com/docs/functions
 */

const {setGlobalOptions} = require("firebase-functions");
const {onRequest} = require("firebase-functions/https");
const logger = require("firebase-functions/logger");
const { defineBoolean } = require("firebase-functions/params");
const {onSchedule} = require("firebase-functions/v2/scheduler");

const admin = require('firebase-admin');
const firebaseConfig = {
  apiKey: "AIzaSyB4H2U7DfbVFFMmT_h6M4AmWjUeKxt1S2k",
  authDomain: "footballdatabaseflutter.firebaseapp.com",
  projectId: "footballdatabaseflutter",
  storageBucket: "footballdatabaseflutter.firebasestorage.app",
  messagingSenderId: "30178968076",
  appId: "1:30178968076:web:f32e426080c58f1610e429"
};

admin.initializeApp(firebaseConfig);
const db = admin.firestore();
const labRef = db.collection('lab').doc('test');

// For cost control, you can set the maximum number of containers that can be
// running at the same time. This helps mitigate the impact of unexpected
// traffic spikes by instead downgrading performance. This limit is a
// per-function limit. You can override the limit for each function using the
// `maxInstances` option in the function's options, e.g.
// `onRequest({ maxInstances: 5 }, (req, res) => { ... })`.
// NOTE: setGlobalOptions does not apply to functions using the v1 API. V1
// functions should each use functions.runWith({ maxInstances: 10 }) instead.
// In the v1 API, each function can only serve one request per container, so
// this will be the maximum concurrent request count.
setGlobalOptions({ maxInstances: 10 });

// Create and deploy your first functions
// https://firebase.google.com/docs/functions/get-started

exports.helloWorld = onRequest((request, response) => {
  logger.info("Hello logs!", {structuredData: true});
  response.send("Hello from Firebase!");
});

exports.pubsub = onSchedule("* * * * *", async (event) => {
    await axios.get('https://cataas.com', {params})
        .then(response => {
            const apiResponse = response.data;
            docRef.set({
                current: apiResponse,
            })
        }).catch(error => {
            console.log(error);
        });
});

exports.readLab = onRequest({timeoutSeconds: 15, cors: true, maxInstances: 10},
    (request, response) => {
        labRef.get().then((doc) => {
            if (doc.exists){
                response.send(doc.data());
            } else {
                logger.info("No such Document!", {structuredData: true});
            }
        })
    });