import 'package:evently/core/modules/onboarding/onboarding_data/onboarding_data.dart';
import 'package:evently/core/modules/widegets/button_widget.dart';
import 'package:flutter/material.dart';

import '../../../config/theme/app_colors.dart';
import '../../../routes/app_routes_name.dart';
class OnboardingCard extends StatefulWidget {
  const OnboardingCard({super.key});

  @override
  State<OnboardingCard> createState() => _OnboardingCardState();
}

class _OnboardingCardState extends State<OnboardingCard> {
  final PageController controller =PageController();
  int currentPage=0;
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final theme= Theme.of(context);
    return Column(
      children: [
        Expanded(
            child:
            PageView.builder(
                controller: controller,
                itemCount:dataModel.length,
                onPageChanged: (index){
                  setState(() {
                    currentPage=index;
                  });
                },
                itemBuilder: (context,index){
                  return Column(
                    children: [
                      dataModel[index].image.image(),
                      SizedBox(height: 16,),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment:MainAxisAlignment.center,
                        children: List.generate(
                          dataModel.length,
                              (index) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: currentPage==index?18:8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: currentPage == index
                                  ? AppColors.mainColor
                                  : AppColors.disable,
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16,),
                     Align(alignment: Alignment.bottomLeft,child:  Text(dataModel[index].title,style: theme.textTheme.titleLarge,),),
                      SizedBox(height: 16,),
                      Text( dataModel[index].paragraph,style: theme.textTheme.bodyLarge?.copyWith(height: 1.5,fontWeight:FontWeight.w400 ,color: AppColors.secText),),
                      SizedBox(height:32,),

                      ButtonWidget(
                        btnText: currentPage==dataModel.length-1?'Get started':'Next',
                        onPressed:() {
                        if(currentPage==dataModel.length-1){
                          Navigator.pushReplacementNamed(context, AppRoutesName.loginRoute);}
                        else{controller.nextPage(
                            duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
                        }},)

                    ],
                  );
                })

        ),



      ],
    );
  }
}
