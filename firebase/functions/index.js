const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();

/**
 *  Performs an asynchronous request to retrieve a team member from Firestore
 * @param {String=} memberRef
 * @return {any} data of the retrieved team member
 */
async function getMember(memberRef) {
  const memberResponse = await memberRef.get();
  console.log("MEMBER RETRIEVED:", memberResponse);
  return memberResponse.data();
}

// listener method
exports.sendListenerPushNotification =
    functions.firestore.document(
        "/disabled/{userId}").onWrite( (snapshot, context) => {
      const beforeTeam = snapshot.before.data();
      const changedTeam = snapshot.after.data();
      if (changedTeam.team.length > beforeTeam.team.length) {
        const newMemberId = changedTeam.team[changedTeam.team.length - 1];
        const memberRef = admin.firestore().collection("helper")
            .doc(`${newMemberId}`);
        return getMember(memberRef).then( (member) => {
          const FCMToken = changedTeam.fcm_token;
          console.log("FCM TOKEN:", FCMToken);
          const payload = {
            notification: {
              title: "Someone has joined your team!",
              body: `${member.name} has joined your team.`,
            },
          };
          return admin.messaging().sendToDevice(FCMToken, payload).then(
              (response) => {
                console.log("Successfully sent message:", response);
                return {success: true};
              }).catch((error) => {
            console.log("ERROR ENCOUNTERED:", error);
            return {error: error.code};
          });
        });
      }

      console.log("No message sent, no change detected.");
      return {success: true};
    });
