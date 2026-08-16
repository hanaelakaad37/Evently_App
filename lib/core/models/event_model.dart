import 'package:flutter/material.dart';

class EventModel {
  static const String collectionName="EventCollection";
  String? eventId;
  String categoryID;
  String title;
  String description;
  DateTime selectedDateTime;
  TimeOfDay selectedTime;
  bool? isFavorite;


  EventModel({
    this.eventId,
    required this.categoryID,
    required this.title,
    required this.description,
    required this.selectedDateTime,
    required this.selectedTime,
     this.isFavorite,
});



/// from object to json
  Map<String,dynamic> toFirebase(){
    return {
      'eventId':eventId,
      'categoryID':categoryID,
      'title':title,
      'description':description,
      'selectedDateTime':selectedDateTime.millisecondsSinceEpoch,
      'selectedTime': selectedTime.hour * 60 + selectedTime.minute,
      'isFavorite':isFavorite



    };
  }

/// from json to object
factory EventModel.fromFireStore(Map<String,dynamic>json){
  final totalMinutes = json['selectedTime'] as int;
  return EventModel(
      eventId: json['eventId'],
      categoryID: json['categoryID'],
      title: json['title'],
      description: json['description'],
      selectedDateTime:DateTime.fromMillisecondsSinceEpoch(json['selectedDateTime']),
        selectedTime: TimeOfDay(
          hour: totalMinutes ~/ 60,
          minute: totalMinutes % 60,
        ),
        isFavorite:json['isFavorite']



    );
}



}


