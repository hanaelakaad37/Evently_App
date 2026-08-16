import 'package:evently/core/models/category_data_model.dart';
import 'package:evently/core/models/event_model.dart';
import 'package:evently/core/modules/layout/widgets/event_card/event_card.dart';
import 'package:evently/core/modules/widegets/button_widget.dart';
import 'package:evently/core/utills/firebase_claude_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../config/gen/assets.gen.dart';
import '../../../config/theme/app_colors.dart';
import '../../../data_source/category_data_source.dart';
import '../../../provider/setting_provider.dart';
import '../../../routes/app_routes_name.dart';
import '../../../services/Snackbar_service.dart';
import '../widgets/tabBarItem/tab_bar_item.dart';
class AddEvent extends StatefulWidget {
  final DateTime? _selectedDateTime;
  const AddEvent({super.key,this._selectedDateTime});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  DateTime? _selectedDateTime;
  TimeOfDay? _selectedTime;

  final _formKey = GlobalKey<FormState>();


  int _selectedIndex=1;
  final _titleController=TextEditingController();
  final _descriptionController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context);
    final SettingProvider provider = Provider.of<SettingProvider>(context);
    return Scaffold(
        appBar: AppBar(
          leading:GestureDetector(
            onTap: (){
              Navigator.pushReplacementNamed(context, AppRoutesName.layoutRoute);
            },
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: provider.isDark()?AppColors.inputsDark:AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color:  provider.isDark()?AppColors.strokeDark:AppColors.stroke
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Assets.icons.arrowBack.svg(),
                ),
              ),
            ) ,
          ),
          title:Text("Add event",style:theme.textTheme.bodyLarge?.copyWith(fontSize: 18) ,),
          centerTitle: true,
        ),

        body:SafeArea(child:
      Padding(
        padding: const EdgeInsets.all( 16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Container(
                  width: double.infinity,
            
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: provider.isDark()?AppColors.strokeDark:AppColors.stroke
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: provider.isDark()?CategoryDataSource.categouries[_selectedIndex].darkIm?.image(fit: BoxFit.cover,):CategoryDataSource.categouries[_selectedIndex].img?.image(fit: BoxFit.cover,),
                  ),
                ),
                DefaultTabController(
                    length: CategoryDataSource.categouries.length-1,
                    child: TabBar(
                        onTap: (index){
                          setState(() {
                            _selectedIndex=index+1;
                          });
                        },
                        isScrollable: true,
                        indicator: BoxDecoration(),
                        tabAlignment: TabAlignment.start,
                        labelPadding: EdgeInsets.symmetric(horizontal: 8),
                        dividerHeight: 0,
            
                        tabs: CategoryDataSource.categouries.skip(1).map(
                                (e)=>TabBarItem(categoryDataModel: e,isSelected: _selectedIndex==CategoryDataSource.categouries.indexOf(e),)
                        ).toList()
                    )),
            
                Text("Title",style: theme.textTheme.bodyLarge,),
                TextFormField(
                  controller: _titleController,
                  cursorColor: AppColors.mainColor,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hint:Text("Event Title" ,style: theme.textTheme.bodyMedium,),
            
                    filled: true,
                    fillColor: provider.isDark()?AppColors.inputsDark:AppColors.white,
                    border: OutlineInputBorder(
                        borderRadius:BorderRadius.circular(16),
                        borderSide:BorderSide(color:provider.isDark()?AppColors.strokeDark:AppColors.stroke) ),
                    enabledBorder: OutlineInputBorder(
                        borderRadius:BorderRadius.circular(16),
                        borderSide:BorderSide(color:provider.isDark()?AppColors.strokeDark:AppColors.stroke) ),
            
                    focusedBorder:  OutlineInputBorder(
                        borderRadius:BorderRadius.circular(16),
                        borderSide:BorderSide(color:provider.isDark()?AppColors.strokeDark:AppColors.stroke) ),
                  ),
            
            
                ),
                Text("Description ",style: theme.textTheme.bodyLarge,),
            
                TextFormField(
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                  controller: _descriptionController,
                  cursorColor: AppColors.mainColor,
                  maxLines: 6,
                  decoration: InputDecoration(
                    hint:Text("Event Description...." ,style: theme.textTheme.bodyMedium,),
            
                    filled: true,
                    fillColor: provider.isDark()?AppColors.inputsDark:AppColors.white,
                    border: OutlineInputBorder(
                        borderRadius:BorderRadius.circular(16),
                        borderSide:BorderSide(color:provider.isDark()?AppColors.strokeDark:AppColors.stroke) ),
                    enabledBorder: OutlineInputBorder(
                        borderRadius:BorderRadius.circular(16),
                        borderSide:BorderSide(color:provider.isDark()?AppColors.strokeDark:AppColors.stroke) ),
            
                    focusedBorder:  OutlineInputBorder(
                        borderRadius:BorderRadius.circular(16),
                        borderSide:BorderSide(color:provider.isDark()?AppColors.strokeDark:AppColors.stroke) ),
                  ),
            
                ),
                Row(
                  children: [
                    provider.isDark()?Assets.icons.calendarAddDark.svg():Assets.icons.calendarAddLight.svg(),
                    SizedBox(width: 8,),
                    Text("Event Date",style: theme.textTheme.bodyLarge,),
                    Spacer(),
                   GestureDetector(
                     onTap: (){
                       _selectEventDate(context);
            
                     },
                     child:
                     Text( _selectedDateTime!=null ? DateFormat("dd, MMM yyyy").format(_selectedDateTime!) : "Choose date",style: theme.textTheme.bodyMedium?.copyWith(
                       color:  provider.isDark()?AppColors.mainColorDark:AppColors.mainColor,
                       decoration: TextDecoration.underline,decorationColor: provider.isDark()?AppColors.mainColorDark:AppColors.mainColor, ),),
                   )
                  ],
                ),
            
            
                Row(
                  children: [
                    provider.isDark()?Assets.icons.clockDark.svg():Assets.icons.clockLight.svg(),
                    SizedBox(width: 8,),
                    Text("Event Time",style: theme.textTheme.bodyLarge,),
                    Spacer(),
                    GestureDetector(
                      onTap: (){
                        _selectEventTime(context);
                      },
                      child:
                      Text(_selectedTime!= null ? _selectedTime!.format(context) :"Choose time",style: theme.textTheme.bodyMedium?.copyWith(
                        color:  provider.isDark()?AppColors.mainColorDark:AppColors.mainColor,
                        decoration: TextDecoration.underline,decorationColor: provider.isDark()?AppColors.mainColorDark:AppColors.mainColor, ),),
                    )
                  ],
                ),
            
                ButtonWidget(
                  onPressed: (){
            
                    if(_formKey.currentState!.validate()){
                      if(_selectedDateTime!=null){
                        if(_selectedTime!=null){
                          final data=  EventModel(
                            categoryID: CategoryDataSource.categouries[_selectedIndex].id,
                            title:_titleController.text,
                            description:_descriptionController.text,
                            selectedDateTime:_selectedDateTime!,
                            selectedTime:_selectedTime!,
                          );
            
                          EasyLoading.show();
                          FirebaseClaudeServices.createNewEvent(data).then((value){


                            if(value){
                              EasyLoading.dismiss();
                              BotToastService.showSuccessMessage("Event Created Successfully ");
                              Navigator.pushReplacementNamed(context, AppRoutesName.layoutRoute);
                            }else{
                              BotToastService.showErrorMessage("Something went wrong");
                            }

                          });


                        }else{
                          BotToastService.showErrorMessage("Please Select Time");
                        }
                      }else{
                        BotToastService.showErrorMessage("Please Select DateTime");
                      }
                    }
            
            
                  },
            
            
                    btnText: "Add event")
              ],
            ),
          ),
        ),
      ))
    );
  }

  void _selectEventDate(BuildContext context)async {
    final pickedDate =  await showDatePicker(context: context,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(Duration(days: 365)));

    if (pickedDate != null) {
      setState(() {
        _selectedDateTime = pickedDate;
      });
    }
  }

  void _selectEventTime(BuildContext context)async {
    final pickedTime = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (pickedTime != null) {
    setState(() {
    _selectedTime = pickedTime;
    });
    }}
}
