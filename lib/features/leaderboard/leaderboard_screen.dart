import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codekameleon/features/leaderboard/leaderboard_card.dart';
import 'package:codekameleon/features/leaderboard/podium_item.dart';
import 'package:codekameleon/model/user_model.dart';
import 'package:flutter/material.dart';

import '../../constant/app_strings.dart';
import 'leaderboard_screen.dart';

 // version 2
class LeaderboardScreen extends StatefulWidget{
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  final ScrollController _scrollController = ScrollController();
  List<UserModel> users = [];
  bool isLoadingMore = false;
  bool hasMore = true;
  DocumentSnapshot? lastDoc;

  @override
  void initState(){
    super.initState();
    _fetchInitialUsers();
    _scrollController.addListener(
      () {
        if (_scrollController.position.pixels ==
            _scrollController.position.maxScrollExtent) {
          if(hasMore){
            _loadMoreUsers();
          }
        }
      },
    );

  }

  Future<void> _fetchInitialUsers() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("users")
        .orderBy("points", descending: true)
        .limit(10).get();


    if (snapshot.docs.isNotEmpty) {
      setState(() {
        // the commented code was used for debugging -MG
        // users = snapshot.docs.map((doc) {
        //   final data = doc.data();
        //   debugPrint("Firestore document data: $data");
        //  return UserModel.fromJson(data);
        // }).toList();
        users = snapshot.docs
            .map((doc) => UserModel.fromJson(doc.data()))
            .toList();
        lastDoc = snapshot.docs.last;
      });

    }
  }


  Future<void> _loadMoreUsers() async {
    if (isLoadingMore || lastDoc == null) return;
    setState(() {
      isLoadingMore = true;
    });
    final nextSnapshot = await FirebaseFirestore.instance
        .collection("users")
        .orderBy("points", descending: true)
        .startAfterDocument(lastDoc!)
        .limit(10).get();

    if (nextSnapshot.docs.isNotEmpty) {
      setState(() {
        users.addAll(nextSnapshot.docs
            .map((doc) => UserModel.fromJson(doc.data()))
            .toList());
        lastDoc = nextSnapshot.docs.last;
        isLoadingMore = false;
      });
    } else {
      setState(() {
        hasMore = false;
        isLoadingMore = false;
      });
    }
  }

  @override
  void dispose(){
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Leaderboard')),
      body: buildList(users),
    );
  }
  Widget buildList(List<UserModel> users) {
    final topThree = users.take(3).toList();
    final others = users.toList();
    //debugPrint(users.isNotEmpty as String?);

    return Column(
      children: [
        SizedBox(
          height: 220,
          child: Row(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (topThree.length > 1)
                Expanded(child: PodiumItem(user: topThree[1], position: 2)),
              if (topThree.isNotEmpty)
                Expanded(child: PodiumItem(user: topThree[0], position: 1)),
              if (topThree.length > 2)
                Expanded(child: PodiumItem(user: topThree[2], position: 3)),
            ],
          ),
        ),
        const SizedBox(height: 10),
        // Rest of the list
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(left: 12, right: 12, bottom: 20),
            physics: const AlwaysScrollableScrollPhysics(),
            controller: _scrollController,
            shrinkWrap: true,
            itemCount: others.length + (isLoadingMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index < others.length) {
                return LeaderboardCard(
                  user: others[index],
                  index: index + 1,
                );
              } else {
                // print("listview  issue");
                // print(isLoadingMore);
                // print(hasMore);
                return const Center(child: CircularProgressIndicator());
              }
            }

          ),
        ),
      ],
    );
  }

}

