//.withAlpha((0.7 * 255).toInt())





//rules_version = '2';
//
// service cloud.firestore {
//   match /databases/{database}/documents {
//     match /{document=**} {
//       allow read, write: if false;
//     }
//   }
// }


final taskTypeKeys = [
  "design",
  "development",
  "writing",
  "marketing",
  "project_management"
];