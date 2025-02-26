// const { onDocumentCreated } = require("firebase-functions/v2/firestore");
// const admin = require("firebase-admin");

// admin.initializeApp();

// exports.listenToChatMessagesFunction = onDocumentCreated(
//   "chats/{chatId}/messages/{messageId}",
//   async (event) => {
//     const messageData = event.data;
//     const chatId = event.params.chatId;
//     const messageId = event.params.messageId;
//     const fromUserId = messageData.fromUser;
//     const userName = messageData.userName;

//     // console.log("🚀 ~ message username:", userName)
//     // console.log("🚀 ~ messageData:", event.params);

//     // Fetch chat document to identify the recipient
//     const chatDoc = await admin
//       .firestore()
//       .collection("chats")
//       .doc(chatId)
//       .get();

//     const chatDocMessagesSnapshot = await admin
//       .firestore()
//       .collection("chats")
//       .doc(chatId)
//       .collection("messages")
//       .get();

//     // const chatDocMessagesSnapshot2 = await admin.firestore().collection(`chats/${chatId}/messages`).get();

//     if (!chatDoc.exists) {
//       console.log(`Chat document with ID ${chatId} does not exist`);
//       return;
//     }

//     const chatData = chatDoc.data();
//     console.log("Chat data fetched:", chatData);

//     const recipientUserId =
//       chatData.user1 === fromUserId ? chatData.user2 : chatData.user1;

//     // Retrieve FCM tokens for the recipient
//     const tokens = await getDeviceTokensForUser(recipientUserId);
//     console.log("Chat data recipientUserId:", recipientUserId);
//     console.log("Chat data token:", tokens);

//     let userNameChat;
//     chatDocMessagesSnapshot.forEach((doc) => {
//         const message = doc.data();
//          userNameChat = message.fromUser == recipientUserId ? message.userName : "You";
//     });
//     console.log("🚀 ~ chatDocMessagesSnapshot.forEach ~ userName:", userName)

//     if (tokens.length === 0) {
//       console.log("No tokens available for the recipient");
//       return;
//     }

//     // Ensure message body is a string
//     const messageBody = String(messageData.message); // Convert to string
//     // console.log("🚀 ~ exports.listenToChatMessagesFunction=onDocumentCreated ~ messageBody:", messageBody)

//     // Prepare notification payload
//     // const payload = {
//     //     notification: {
//     //         title: `New message from ${messageData.userName}`,
//     //         body: messageBody,
//     //     },
//     //     data: {
//     //         chatId,
//     //         messageId: event.params.messageId,
//     //     },
//     // };

//     console.log("tokennya " + tokens[0]);
//     // Prepare the message object with tokens
//     const message = {
//       token: tokens[0], // Array of FCM tokens
//       notification: {
//         title: `New message from ${messageData.userName}`,
//         body: messageBody,
//       },
//       data: {
//         chatId,
//         type: "chatMessage",
//         messageId: event.params.messageId,
//       },
//     };
//     console.log(
//       "🚀 ~ exports.listenToChatMessagesFunction=onDocumentCreated ~ message:",
//       message
//     );

//     // Send notification using send() with tokens
//     try {
//       const response = await admin.messaging().send(message);
//       if (response.failureCount > 0) {
//         console.error("Failed to send some notifications:", response.responses);
//       } else {
//         console.log("Notification sent successfully:", response);
//       }
//     } catch (error) {
//       console.error("Error sending notification:", error);
//     }
//   }
// );

// // Helper function to get FCM tokens for a specific user
// async function getDeviceTokensForUser(userId) {
//   const tokensSnapshot = await admin
//     .firestore()
//     .collection("fcmTokens")
//     .where("userId", "==", userId)
//     .get();
//   const tokens = [];
//   tokensSnapshot.forEach((doc) => {
//     if (doc.exists && doc.data().token) {
//       tokens.push(doc.data().token);
//     }
//   });
//   return tokens;
// }

// const { onDocumentCreated } = require("firebase-functions/v2/firestore");
// const admin = require("firebase-admin");

// admin.initializeApp();

// exports.listenToChatMessagesFunction = onDocumentCreated(
//   "chats/{chatId}/messages/{messageId}",
//   async (event) => {
//     const messageData = event.data;
//     const chatId = event.params.chatId;
//     const messageId = event.params.messageId;
//     const fromUserId = messageData.fromUser;
//     const userName = messageData.userName;

//     // Fetch chat document to identify the recipient
//     const chatDoc = await admin
//       .firestore()
//       .collection("chats")
//       .doc(chatId)
//       .get();

//       const chatDocMessagesSnapshot = await admin
//       .firestore()
//       .collection("chats")
//       .doc(chatId)
//       .collection("messages")
//       .orderBy("sentAt", "desc") // Sort by timestamp in descending order
//       .limit(1) // Limit to 1 to get the most recent message
//       .get();

//     if (!chatDoc.exists) {
//       console.log(`Chat document with ID ${chatId} does not exist`);
//       return;
//     }

//     const chatData = chatDoc.data();
//     // console.log("Chat data fetched:", chatData);

//     // Determine the recipient userId based on fromUserId
//     const recipientUserId = chatData.user1 === fromUserId ? chatData.user2 : chatData.user1;

//     // Retrieve FCM tokens for the recipient
//     const tokens = await getDeviceTokensForUser(recipientUserId);

//     // Get the username for the recipient from chat messages
//     let recipientUserName = "You"; // Default to "You" if no match is found
//     let thelatestMessage = "Pending..."; // Default to "You" if no match is found

//     if (!chatDocMessagesSnapshot.empty) {
//         const message = chatDocMessagesSnapshot.docs[0].data(); // Get the most recent message
//         if (message.fromUser === recipientUserId) {
//             recipientUserName = message.userName; // Found the username for recipientUserId
//             thelatestMessage = message.message; // Found the message for recipientUserId
//         }
//         // console.log("🚀 ~ message:", message)
//       }

//     console.log("Final recipient username:", recipientUserName);

//     if (tokens.length === 0) {
//       console.log("No tokens available for the recipient");
//       return;
//     }

//     // Ensure message body is a string
//     const messageBody = String(messageData.message);

//     // Prepare notification payload
//     const message = {
//       token: tokens[0], // Array of FCM tokens
//       notification: {
//         title: `New message from ${recipientUserName}`,
//         body: thelatestMessage,
//       },
//       data: {
//         chatId,
//         type: "chatMessage",
//         messageId: event.params.messageId,
//       },
//     };

//     // Send notification using send() with tokens
//     try {
//       const response = await admin.messaging().send(message);
//       if (response.failureCount > 0) {
//         console.error("Failed to send some notifications:", response.responses);
//       } else {
//         console.log("Notification sent successfully:", response);
//       }
//     } catch (error) {
//       console.error("Error sending notification:", error);
//     }
//   }
// );

// // Helper function to get FCM tokens for a specific user
// async function getDeviceTokensForUser(userId) {
//   const tokensSnapshot = await admin
//     .firestore()
//     .collection("fcmTokens")
//     .where("userId", "==", userId)
//     .get();
//   const tokens = [];
//   tokensSnapshot.forEach((doc) => {
//     if (doc.exists && doc.data().token) {
//       tokens.push(doc.data().token);
//     }
//   });
//   return tokens;
// }
// /chats/74VDKtHwxhP93wfT6e4V/messages/b460dXTVGWcFNoohspu3
// dan didalam chatId 74VDKtHwxhP93wfT6e4V memiliki user1, user2 dan messages collection

// contoh semisal, ada user1 chat pastikan yang menerima message adalah user2, dan sebaliknya jika user2 menerima message maka user1 adalah yang menerima message
const { onDocumentCreated } = require("firebase-functions/v2/firestore");
const admin = require("firebase-admin");

admin.initializeApp();

exports.listenToChatMessagesFunction = onDocumentCreated(
  "chats/{chatId}/messages/{messageId}",
  async (event) => {
    const messageData = event.data.data();
    const chatId = event.params.chatId;
    const fromUserId = messageData.fromUser;

    console.log("🚀 ~ messageData:", messageData);
    // Fetch the chat document to identify the recipient
    const chatDoc = await admin
      .firestore()
      .collection("chats")
      .doc(chatId)
      .get();

    if (!chatDoc.exists) {
      console.log(`Chat document with ID ${chatId} does not exist`);
      return;
    }

    const chatData = chatDoc.data();
    const recipientUserId =
      chatData.user1 === fromUserId ? chatData.user2 : chatData.user1;
    // console.log("🚀 ~ fromUserId:", fromUserId)
    // console.log("🚀 ~ chatData.user1:", chatData.user1)
    // console.log("🚀 ~ chatData.user2:", chatData.user2)

    // Retrieve FCM tokens for the recipient
    const tokens = await getDeviceTokensForUser(recipientUserId);
    if (tokens.length === 0) {
      console.log("No tokens available for the recipient");
      return;
    }

    // Fetch the latest message sent in the chat
    // const chatDocMessagesSnapshot = await admin
    //   .firestore()
    //   .collection("chats")
    //   .doc(chatId)
    //   .collection("messages")
    //   .orderBy("sentAt", "desc") // Sort by timestamp in descending order
    //   .limit(1) // Limit to 1 to get the most recent message
    //   .get();

    // Default values in case no recent message is found
    // let recipientUserName = "You";
    // let latestMessageBody = "New message";

    // if (!chatDocMessagesSnapshot.empty) {
    //   const latestMessage = chatDocMessagesSnapshot.docs[0].data();
    //   // Use the recipient's username in the notification if available
    //   recipientUserName = latestMessage.fromUser === recipientUserId ? latestMessage.userName : "You";
    //   latestMessageBody = latestMessage.message;
    //   console.log("🚀 ~ recipientUserId:", recipientUserId);
    //   console.log("🚀 ~ recipientUserName:", recipientUserName);
    //   console.log("🚀 ~ latestMessage.userName:", latestMessage.userName);
    // }

    // Prepare the notification message
    const notificationMessage = {
      token: tokens[0],
      notification: {
        title: `New message from ${messageData.userName}`,
        body: messageData.message,
      },
      data: {
        chatId,
        // type: "chatMessage",
        type: messageData.type,
        messageId: event.params.messageId,
        fileUrl: messageData.type === "file" ? messageData.message : "", // URL file 
        imgUrl: messageData.type === "img" ? messageData.message : "",
      },
    };
    console.log("🚀 ~ notificationMessage:", notificationMessage);

    // Send the notification
    try {
      const response = await admin.messaging().send(notificationMessage);
      console.log("Notification sent successfully:", response);
    } catch (error) {
      console.error("Error sending notification:", error);
    }
  }
);

// Helper function to get FCM tokens for a specific user
async function getDeviceTokensForUser(userId) {
  const tokensSnapshot = await admin
    .firestore()
    .collection("fcmTokens")
    .where("userId", "==", userId)
    .get();
  console.log("🚀 ~ getDeviceTokensForUser ~ tokensSnapshot:", tokensSnapshot);
  const tokens = [];
  tokensSnapshot.forEach((doc) => {
    if (doc.exists && doc.data().token) {
      tokens.push(doc.data().token);
    }
  });
  return tokens;
}
