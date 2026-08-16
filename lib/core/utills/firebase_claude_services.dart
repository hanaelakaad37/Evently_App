import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/models/event_model.dart';

class FirebaseClaudeServices {

  static CollectionReference<EventModel>_getCollectionRef(){
    return FirebaseFirestore.instance.collection(EventModel.collectionName).withConverter(
    fromFirestore: ((snapshot, options) => EventModel.fromFireStore(snapshot.data()!)),

        toFirestore: (data,option)=>data.toFirebase(),
    );
  }

/// create
  static Future<bool> createNewEvent(EventModel eventModel){

    try{
      final collectionRef=_getCollectionRef();
      final docRef =collectionRef.doc();
      eventModel.eventId=docRef.id;
       docRef.set(eventModel);
       return Future.value(true);

    }catch(error){
      return Future.value(false);
    }

  }
///  get
  Future<List<EventModel> > getEventData()async{
    List <EventModel> eventDataList =[];
    final collectionRef=_getCollectionRef();
    final data =await  collectionRef.get();

    eventDataList=data.docs.map((e)=>e.data()).toList();
    return eventDataList;


  }

/// update
 static Future<void> updateEventData(EventModel eventModel){
    final collectionRef=_getCollectionRef();
    final docRef =collectionRef.doc(eventModel.eventId);
    return docRef.update(eventModel.toFirebase());
  }

  /// DELETE
  static Future<void> deleteEventData(EventModel eventModel){
    final collectionRef=_getCollectionRef();
    final docRef =collectionRef.doc(eventModel.eventId);
    return docRef.delete();
  }



  /// stream
static Stream<QuerySnapshot<EventModel>> getRealTimeEventData(String categoryID){


    final collectionRef = categoryID != 'All'? _getCollectionRef().where(
          "categoryID", isEqualTo: categoryID
      ) :_getCollectionRef();

  return collectionRef.snapshots();

}

}