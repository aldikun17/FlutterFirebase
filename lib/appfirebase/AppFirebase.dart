import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AppFirebase {

  firebaseLogin( credentials ) async {

    try{

      final userCredentials = await FirebaseAuth.instance.signInWithEmailAndPassword(

        email: credentials['email'],

        password: credentials['password']
        
      );

      return userCredentials;

    } catch(e){

      return "400";

    }
    
  }

  authDestroy() async {

    FirebaseAuth.instance.signOut();

  }

  appRegister( registrationInput ) async {

    var notifMessage;

    try {

      final register = await FirebaseAuth.instance.createUserWithEmailAndPassword(

        email: registrationInput['email'],

        password: registrationInput['password']
        
      );

      return true;

    } on FirebaseAuthException catch(e){

      if(e.message == 'The email address is already in use by another account.'){

        notifMessage = 'Email Already Exist';

      }

    }

    return notifMessage;

  }

  showContent( String tableName , List<String> dataCollection  ) async {

    try {
      //tableName = products FirebaseFirestore.instance.collection('products').get() 
      await FirebaseFirestore.instance.collection(tableName).get().then(
        (snapshot) => snapshot.docs.forEach((tableReference){
          dataCollection.add(tableReference.reference.id);
        }),
      );

    } catch (e) {

      return e;

    }

  }

  store( collectionInput , table ) async {

    try {

      var processResult = await FirebaseFirestore.instance.collection(table).add(collectionInput);

      return processResult;

    } on FirebaseException catch (fe_e) {
      
      return fe_e;

    } catch(err){

      return err;

    }

  }

  updateCollection( updateInput , collectionName , documentId ) async{

    var collection = FirebaseFirestore.instance.collection(collectionName);

    var update = collection
                 .doc(documentId)
                 .update(updateInput)
                 .then((value) => print("User Updated"))
                 .catchError((error) => print("failed to update user $error"));

  }

  updateClient() async {



  }



}