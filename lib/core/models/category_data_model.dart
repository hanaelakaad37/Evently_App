import 'package:flutter/cupertino.dart';

import '../config/gen/assets.gen.dart';


class  CategoryDataModel {
  final String id;
   final String category ;
    final  IconData icon;
    final AssetGenImage?  img;
    final AssetGenImage? darkIm;


   CategoryDataModel({
     required this.id,
     required this.category,
      required this.icon,
       this.img,
     this.darkIm
});

}