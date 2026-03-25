import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:artryon_thesis/models/shoe_model.dart';

class FirestoreService {
  final CollectionReference shoesCollection =
      FirebaseFirestore.instance.collection('shoes');

  // Get shoes as a Stream (real-time updates)
  Stream<List<Shoe>> getShoes() {
    return shoesCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Shoe.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // Alternative: get shoes once (Future)
  Future<List<Shoe>> getShoesOnce() async {
    var snapshot = await shoesCollection.get();
    return snapshot.docs.map((doc) {
      return Shoe.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
    }).toList();
  }

  // Optional: Add a new shoe
  Future<void> addShoe(Shoe shoe) {
    return shoesCollection.add(shoe.toFirestore());
  }

  // Optional: Update a shoe
  Future<void> updateShoe(Shoe shoe) {
    return shoesCollection.doc(shoe.id).update(shoe.toFirestore());
  }

  // Optional: Delete a shoe
  Future<void> deleteShoe(String id) {
    return shoesCollection.doc(id).delete();
  }
}