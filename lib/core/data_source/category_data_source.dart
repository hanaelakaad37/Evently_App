import 'package:evently/core/models/category_data_model.dart';
import 'package:flutter/material.dart';

import '../config/gen/assets.gen.dart';

class CategoryDataSource {


  static final List<CategoryDataModel> categouries=
  [
    CategoryDataModel(
      id: 'All',
      category: 'All',
  icon: Icons.border_all_rounded,

  ),

    CategoryDataModel(
   id: 'Sports',
  category: 'Sports',
  icon: Icons.directions_bike_outlined,
  img: Assets.images.sport1,
  darkIm: Assets.images.sport,
  ),

    CategoryDataModel(
      id: 'BookClub',
      category: 'BookClub',
  icon: Icons.menu_book_outlined,
  img:  Assets.images.bookClub1,
  darkIm:  Assets.images.bookClub,
  ),

    CategoryDataModel(
      id: 'BirthDay',
  category: 'BirthDay',
  icon: Icons.cake_outlined,
  img:  Assets.images.birthday1,
  darkIm: Assets.images.birthday,
  ),

    CategoryDataModel(
      id: 'Meeting',
  category: 'Meeting',
  icon: Icons.meeting_room_outlined,
  img: Assets.images.meeting1,
  darkIm:  Assets.images.meeting,
  ),

    CategoryDataModel(
      id: 'Exhibition',
  category: 'Exhibition',
  icon:  Icons.meeting_room_outlined,
  img:  Assets.images.exhibition1,
  darkIm: Assets.images.exhibition,
  ),

  ];


  static CategoryDataModel getCategoryByID(String categoryID){
    return categouries.firstWhere((e) => e.id==categoryID);
  }
}