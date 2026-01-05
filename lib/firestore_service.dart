import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  DocumentReference<Map<String, dynamic>> get _userDocRef {
    final user = _auth.currentUser;
    return _firestore.collection('users').doc(user!.uid);
  }

  initHighScore() async {
    final user = _auth.currentUser;

    if (user == null) {
      return null;
    }

    final DocumentSnapshot docSnapshot = await _userDocRef.get();
    if (!docSnapshot.exists) {
      // If the document doesn't exist, create it with a default high score of 0
      await _userDocRef.set({'highScore': 0});
    } else {
      print('User document already exists.');
    }
  }

  // GET HIGH SCORE
  getHighScore() async {
    final user = _auth.currentUser;
    if (user == null) {
      return null;
    }

    final doc = await _userDocRef.get();
    return doc.data()?['highScore'] ?? 0;
  }

  // UPDATE HIGH SCORE
  updateHighScore(int currentScore) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final oldScore = await getHighScore();
    if (currentScore > oldScore) {
      _userDocRef.update({'highScore': currentScore});
    } else {
      return;
    }
  }
}
