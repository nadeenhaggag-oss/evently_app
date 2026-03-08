import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import '../models/task_model.dart';
import '../models/user_model.dart';

class FirebaseFunctions {
  static CollectionReference<UserModel> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection("Users")
        .withConverter<UserModel>(
          fromFirestore: (snapshot, options) {
            return UserModel.fromJson(snapshot.data()!);
          },
          toFirestore: (value, options) {
            return value.toJson();
          },
        );
  }

  static createUserDB(UserModel user) {
    var collection = getUsersCollection();
    var docRef = collection.doc(user.id);
    return docRef.set(user);
  }

  static CollectionReference<TaskModel> getTasksCollection() {
    return FirebaseFirestore.instance
        .collection("Tasks")
        .withConverter<TaskModel>(
          fromFirestore: (snapshot, options) {
            return TaskModel.fromJson(snapshot.data()!);
          },
          toFirestore: (value, options) {
            return value.toJson();
          },
        );
  }

  static Future<void> createTask(TaskModel task) {
    var collection = getTasksCollection();
    var doc = collection.doc();
    task.id = doc.id;
    return doc.set(task);
  }

  static Future<void> deleteTask(TaskModel task) {
    var collection = getTasksCollection();
    return collection.doc(task.id).delete();
  }

  static Future<void> updateTask(TaskModel task) {
    var collection = getTasksCollection();
    return collection.doc(task.id).update(task.toJson());
  }

  static Stream<QuerySnapshot<TaskModel>> getFavoriteTasks() {
    var collection = getTasksCollection();

    return collection.where("isFavorite", isEqualTo: true).snapshots();
  }

  static Stream<QuerySnapshot<TaskModel>> getStreamTasks({String? category}) {
    var collection = getTasksCollection();

    if (category != null) {
      return collection
          .where("userId", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
          .where("category", isEqualTo: category)
          .snapshots();
    }

    return collection
        .where("userId", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .snapshots();
  }

  static signOut() {
    FirebaseAuth.instance.signOut();
  }

  static Future<UserModel?> readUser() async {
    var collection = getUsersCollection();
    var userDoc = await collection
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .get();

    return userDoc.data();
  }

  static Future<QuerySnapshot<TaskModel>> getTasks() {
    var collection = getTasksCollection();
    return collection.get();
  }

  static Future<void> createUser(
    String email,
    String password,
    String name,
    Function onSuccess,
    Function onError,
  ) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      createUserDB(
        UserModel(
          email: email,
          name: name,
          createdAt: DateTime.now().millisecondsSinceEpoch,
          id: credential.user!.uid,
        ),
      );

      // credential.user!.sendEmailVerification();
      onSuccess();
    } on FirebaseAuthException catch (e) {
      onError(e.message);
    } catch (e) {
      onError("Something went wrong");
    }
  }

  static Future<void> login(
    String emailAddress,
    String password,
    Function onSuccess,
    Function onError,
    Function onloading,
  ) async {
    try {
      onloading();
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailAddress,
        password: password,
      );
      onSuccess();
      // if (credential.user!.emailVerified) {
      //   onSuccess();
      // } else {
      //   onError("Please verify your email");
      // }
    } on FirebaseAuthException catch (e) {
      onError(e.message);
    }
  }
}
