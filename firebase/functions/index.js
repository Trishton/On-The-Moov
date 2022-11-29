const functions = require("firebase-functions");
const admin = require("firebase-admin");
const serviceAccount = require(
    "./on-the-moov-serviceAccountKey.json");

admin.initializeApp({messagingSenderId: "304646016759",
  credential: admin.credential.cert(serviceAccount)});


// //http request method
// exports.sendHttpPushNotification = functions.https.onRequest((req, res) => {
// const userId = req.body.userId; //get params like this
// ...

// listener method
exports.sendListenerPushNotification =
    functions.firestore.document(
        "/disabled/{userId}").onWrite((snapshot, context) => {
    //   const userId = context.params.userId; // get params like this
      const changedTeam = snapshot.after.data();
      const FCMToken = changedTeam.fcm_token;
      console.log("FCM TOKEN:", FCMToken);
      const payload = {
        notification: {
          title: "cloud function demo",
          body: "test demo message",
        },
        data: {
          body: "test message",
        },
      };
      console.log("FCM TOKEN2:", FCMToken);
      return admin.messaging().sendToDevice(FCMToken, payload).then(
          (response) => {
            console.log("Successfully sent message:", response);
            return {success: true};
          }).catch((error) => {
        console.log("ERROR WHOLE", error);
        console.log("ERROR ENCOUNTERED:", error.code);
        console.log("ERROR", error.body);
        return {error: error.code};
      });
    });
