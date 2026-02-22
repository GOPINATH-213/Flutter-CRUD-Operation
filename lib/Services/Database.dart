import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseMethods {
  Future<void> addAddPageDetails(
    Map<String, dynamic> addPageInfoMap,
    String id,
  ) async {
    await FirebaseFirestore.instance
        .collection('Add')
        .doc(id)
        .set(addPageInfoMap);
  }

  Future<Stream<QuerySnapshot>> getAddPageDetails() async {
    return await FirebaseFirestore.instance.collection('Add').snapshots();
  }

  Future EditAddPageDetails(String id, Map<String, dynamic> EditInfoMap) async {
    return await FirebaseFirestore.instance
        .collection('Add')
        .doc(id)
        .update(EditInfoMap);
  }

  Future DeleteAddPageDetails(String id) async {
    return await FirebaseFirestore.instance.collection('Add').doc(id).delete();
  }
}
