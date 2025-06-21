import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codekameleon/extension/context_extension.dart';
import 'package:codekameleon/features/home/leaderboard_tile.dart';
import 'package:codekameleon/features/home/search_field.dart';
import 'package:codekameleon/features/profile/profile_screen.dart';
import 'package:codekameleon/helper/ad_helper.dart';
import 'package:codekameleon/helper/language_helper.dart';
import 'package:codekameleon/provider/user_provider.dart';
import 'package:codekameleon/widgets/language_tile.dart';
import 'package:codekameleon/widgets/heading.dart';
import 'package:codekameleon/widgets/native_ad_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../constant/app_strings.dart';
import '../../widgets/recent_language_tile.dart';
import '../setting/setting_screen.dart';
import 'package:provider/provider.dart';
import 'quiz_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>  with WidgetsBindingObserver{
  //adding AppLifecycleListener to update user online status and last seen -MG
  //late final AppLifecycleListener _listener;
  @override
  void initState() {
    AdHelper.initGoogleMobileAds();
    super.initState();
    _updateUserOnlineStatusAndLastSeen(true); // triggering on launch
    WidgetsBinding.instance.addObserver(this);
    // _listener = AppLifecycleListener(
    //   onShow: () => _updateUserOnlineStatusAndLastSeen(true),
    //   onResume: () => _updateUserOnlineStatusAndLastSeen(true),
    //   onRestart: () => _updateUserOnlineStatusAndLastSeen(true),
    //   onPause: () => _updateUserOnlineStatusAndLastSeen(false),
    //   onHide: () => _updateUserOnlineStatusAndLastSeen(false),
    //   onInactive: () => _updateUserOnlineStatusAndLastSeen(false),
    //   onDetach: () => _updateUserOnlineStatusAndLastSeen(false),
    //   onStateChange: (AppLifecycleState state) {
    //     debugPrint('AppLifecycleState: $state');
    //   },
    // );
  }

  @override
  void dispose() {
   // _listener.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if(state == AppLifecycleState.resumed ) {
      _updateUserOnlineStatusAndLastSeen(true);
    } else if( state == AppLifecycleState.paused || state == AppLifecycleState.detached || state == AppLifecycleState.inactive) {
      _updateUserOnlineStatusAndLastSeen(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserProvider>().user;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Hero(
                tag: AppStrings.profilePicTag,
                child: CircleAvatar(
                  radius: 24,
                  backgroundImage: user.imageUrl != null
                      ? CachedNetworkImageProvider(user.imageUrl!)
                      : null,
                  child: user.imageUrl == null
                      ? Icon(
                          Icons.person_4,
                          color: context.colorScheme.primary,
                          // size: 100,
                          // color: context.colorScheme.primary,
                        )
                      : null,
                  backgroundColor: user.imageUrl == null
                      ? context.colorScheme.surfaceContainerHigh
                      : null,
                ),
              ),
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SettingScreen()));
              },
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SearchField(),
                QuizList(),
                const SizedBox(height: 20),
                if (LanguageHelper.recentLanguage != null)
                  const Heading(title: AppStrings.currentlyLearning),
                  SizedBox(height: 5,),
                if (LanguageHelper.recentLanguage != null)
                  RecentLanguageTile(language: LanguageHelper.recentLanguage!),
                const LeaderboardTile(),
                const Heading(title: AppStrings.popularTutorials),
                const SizedBox(height: 5,),
                Center(
                  child: Wrap(
                    spacing: 15,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    runAlignment: WrapAlignment.center,
                    children: List.generate(
                      LanguageHelper.language.length,
                      (i) => LanguageTile(language: LanguageHelper.language[i]),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                // const SizedBox(height: 20),
                if (!kIsWeb && Platform.isAndroid) const NativeAdWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // update user online status and last seen function -MG
  Future<void> _updateUserOnlineStatusAndLastSeen (bool isOnline) async{
    debugPrint("Updating isOnline to $isOnline");
    var valueOfBool = false;
    if(isOnline) valueOfBool = true;
    final user = FirebaseAuth.instance.currentUser;
    if(user == null) return;
    await FirebaseFirestore.instance.collection('users').doc(user.uid).update({'isOnline' : valueOfBool, 'lastSeenAt': DateTime.now().toIso8601String()});
  }


}
