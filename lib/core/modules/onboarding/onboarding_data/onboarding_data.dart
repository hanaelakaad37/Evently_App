import 'package:evently/core/config/gen/assets.gen.dart';

class OnboardingData {
  final AssetGenImage image;
  final String  title;
  final String paragraph;

  OnboardingData({required this.image,required this.title ,required this.paragraph});


}

List<OnboardingData> dataModel=[
OnboardingData(image: Assets.images.hotTrending, title: 'Find Events That Inspire You', paragraph: "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you."),
  OnboardingData(image:  Assets.images.beingCreative, title: 'Effortless Event Planning', paragraph: "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests."),
  OnboardingData(image:  Assets.images.socialMedia, title: "Connect with Friends & Share Moments", paragraph: "Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories."),
];