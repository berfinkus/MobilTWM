import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Firebase yapılandırıldıktan ve kullanıcı giriş yaptıktan sonra kullanılır.
class FirebaseSourceRepository {
  FirebaseSourceRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _sources {
    final user = _auth.currentUser;
    if (user == null) throw StateError('Önce giriş yapmalısın.');
    return _firestore.collection('users').doc(user.uid).collection('sources');
  }

  Future<void> addSource({required String title, required String text}) async {
    if (title.trim().isEmpty || text.trim().isEmpty) {
      throw ArgumentError('Kaynak adı ve metni gereklidir.');
    }
    await _sources.add({
      'title': title.trim(),
      'text': text.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> watchSources() =>
      _sources.orderBy('createdAt', descending: true).snapshots();

  Future<void> deleteSource(String id) => _sources.doc(id).delete();
}
