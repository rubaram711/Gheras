const express = require("express");
const admin = require("firebase-admin");
const serviceAccount = require("./service_account.json");

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

const app = express();
app.use(express.json());

app.post("/notify", async (req, res) => {
  const uid = req.body.uid;

  try {
    const doc = await admin.firestore().collection("Users").doc(uid).get();
    if (!doc.exists) throw new Error("المستخدم غير موجود");

    const token = doc.data().fcmToken;

    const message = {
      notification: {
        title: "تمت الموافقة!",
        body: "تمت الموافقة على طلب الطالب 🎉",
      },
      data: {
        customTitle: "تمت الموافقة!",
        customBody: "تمت الموافقة على طلب الطالب 🎉",
      },
      token: token,
    };

    const response = await admin.messaging().send(message);
    res.send("تم إرسال الإشعار بنجاح: " + response);
  } catch (error) {
    res.status(500).send("فشل إرسال الإشعار: " + error.message);
  }
});

app.listen(3000, () => console.log("🚀 Server running on port 3000"));