import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codekameleon/features/leaderboard/leaderboard_card.dart';
import 'package:codekameleon/features/leaderboard/podium_item.dart';
import 'package:codekameleon/model/user_model.dart';
import 'package:flutter/material.dart';

import '../../constant/app_strings.dart';
import 'leaderboard_screen.dart';

// // version 2
// class LeaderboardScreen extends StatefulWidget{
//   const LeaderboardScreen({Key? key}) : super(key: key);
//
//   @override
//   _LeaderboardScreenState createState() => _LeaderboardScreenState();
// }
//
// class _LeaderboardScreenState extends State<LeaderboardScreen> {
//   final ScrollController _scrollController = ScrollController();
//   List<UserModel> users = [];
//   bool isLoadingMore = false;
//   bool hasMore = true;
//   DocumentSnapshot? lastDoc;
//
//   @override
//   void initState(){
//     super.initState();
//     _fetchInitialUsers();
//     _scrollController.addListener(
//       () {
//         if (_scrollController.position.pixels ==
//             _scrollController.position.maxScrollExtent) {
//           if(hasMore){
//             _loadMoreUsers();
//           }
//         }
//       },
//     );
//
//   }
//
//   Future<void> _fetchInitialUsers() async {
//     final initialQuery = await FirebaseFirestore.instance
//         .collection("users")
//         .orderBy("points", descending: true)
//         .limit(10);
//
//     initialQuery.snapshots().listen((snapshot) {
//       if (snapshot.docs.isNotEmpty) {
//         setState(() {
//           users = snapshot.docs
//               .map((doc) => UserModel.fromJson(doc.data()))
//               .toList();
//           lastDoc = snapshot.docs.last;
//         });
//
//       }
//     });
//   }
//
//   Future<void> _loadMoreUsers() async {
//     if (isLoadingMore || lastDoc == null) return;
//     setState(() {
//       isLoadingMore = true;
//     });
//     final additionalQuery = await FirebaseFirestore.instance
//         .collection("users")
//         .orderBy("points", descending: true)
//         .startAfterDocument(lastDoc!)
//         .limit(10);
//
//     final snapshot = await additionalQuery.get();
//     if (snapshot.docs.isNotEmpty) {
//       setState(() {
//         users.addAll(snapshot.docs
//             .map((doc) => UserModel.fromJson(doc.data()))
//             .toList());
//         lastDoc = snapshot.docs.last;
//         isLoadingMore = false;
//       });
//     } else {
//       setState(() {
//         hasMore = false;
//         isLoadingMore = false;
//       });
//     }
//   }
//
//   @override
//   void dispose(){
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Leaderboard')),
//       body: ListView.builder(
//         controller: _scrollController,
//         itemCount: users.length + (isLoadingMore ? 1 : 0),
//         itemBuilder: (context, index) {
//           if (index < users.length) {
//             return ListTile(
//               title: Text(users[index].name), // Assuming your UserModel has a name field
//               subtitle: Text('Points: ${users[index].points}'),
//             );
//           } else if (isLoadingMore) {
//             return Center(child: CircularProgressIndicator());
//           } else {
//             return const SizedBox.shrink();
//           }
//         },
//       ),
//     );
//   }
//
// }


// converted LeaderboardScreen to stateful widget -MG
//version 1
class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  _LeaderboardScreenState createState() => _LeaderboardScreenState();

}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  final ScrollController _scrollController = ScrollController();
  List<UserModel> users = [];
  //bool isLoadingMore = false;
  bool isLoadingMore = true;
  bool hasMore = true;
  UserModel? lastDoc;
  late Stream<QuerySnapshot<Map<String, dynamic>>> initialStream;

  @override
  void initState() {
    super.initState();
    initialStream = _getInitialUserStream();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if(hasMore){
          loadMore();
        }
      }
    });
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> _getInitialUserStream() {
    return FirebaseFirestore.instance
        .collection("users")
        .orderBy("points", descending: true)
        .limit(15)
        .snapshots();
  }

  Future<void> loadMore() async{
    if (isLoadingMore || !hasMore) return;
    setState(() {
      isLoadingMore = true;
    });
    lastDoc = users.isNotEmpty ? users.last : null;
    if (lastDoc != null) {
      final newUsers = await FirebaseFirestore.instance
          .collection("users")
          .orderBy("points", descending: true)
          .startAfterDocument(lastDoc! as DocumentSnapshot<Object?>)
          .limit(5)
          .get();

      if (newUsers.docs.isNotEmpty){
        setState(() {
          users.addAll(newUsers.docs
          .map((doc) => UserModel.fromJson(doc.data()))
          .toList());
          lastDoc = users.last;
        });
      } else {
        setState(() {
          hasMore = false;
        });
      }

    }
    setState(() {
      isLoadingMore = false;
    });

  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.leaderboard)),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: initialStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting && users.isEmpty){
              print("Snapshot connection state issue");
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError){
              return const Center(child: Text("Something went wrong"));
            } else if (snapshot.hasData) {
              users = snapshot.data!.docs
                  .map((doc) => UserModel.fromJson(doc.data()))
                  .toList();
              print(users);
              return buildList(users);
            } else {
              return const Center(child: Text("No data found"));
            }
          },
      ),

    );
  }

  Widget buildList(List<UserModel> users) {
    final topThree = users.take(3).toList();
    final others = users.toList();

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
                print("listview  issue");
                return const Center(child: CircularProgressIndicator());
              }
            }
          
          ),
        ),
      ],
    );
  }
}


// ListView.builder(
// controller: _scrollController,
// itemCount: users.length + (isLoadingMore ? 1 : 0),
// itemBuilder: (context, index) {
// if (index < users.length){
// return LeaderboardCard(
// user: users[index],
// index: index + 1,
// );
// } else {
// return const Center(child: CircularProgressIndicator());
// }
// },
// );

// class LeaderboardScreen extends StatelessWidget {
//   const LeaderboardScreen({super.key});
//
//   // adding scrollcontroller -MG
//   final ScrollController _scrollController = ScrollController();
//   bool _isScrolled = false;
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text(AppStrings.leaderboard)),
//       body: SingleChildScrollView(
//         child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
//             stream: FirebaseFirestore.instance
//                 .collection("users")
//                 .orderBy("points", descending: true)
//                 .limit(8)
//                 .snapshots(),
//             builder: (context, snapshot) {
//               if (snapshot.connectionState == ConnectionState.waiting) {
//                 return const Center(child: CircularProgressIndicator());
//               } else if (snapshot.hasError) {
//                 return const Center(child: Text("Something went wrong"));
//               } else if (snapshot.data != null &&
//                   snapshot.data!.docs.isNotEmpty) {
//                 final users = snapshot.data!.docs
//                     .map((e) => UserModel.fromJson(e.data()))
//                     .toList();
//                 return buildList(users);
//               } else {
//                 return const Center(child: Text("No data found"));
//               }
//             }),
//       ),
//     );
//   }
//
//   Widget buildList(List<UserModel> users) {
//     final topThree = users.take(3).toList();
//     final others = users.skip(3).toList();
//
//     return Column(
//       children: [
//         SizedBox(
//           height: 220,
//           child: Row(
//             spacing: 20,
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               if (topThree.length > 1)
//                 Expanded(child: PodiumItem(user: topThree[1], position: 2)),
//               if (topThree.isNotEmpty)
//                 Expanded(child: PodiumItem(user: topThree[0], position: 1)),
//               if (topThree.length > 2)
//                 Expanded(child: PodiumItem(user: topThree[2], position: 3)),
//             ],
//           ),
//         ),
//        // const SizedBox(height: 10),
//         // Rest of the list
//         ListView.builder(
//           padding: const EdgeInsets.only(left: 12, right: 12, bottom: 20),
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           itemCount: others.length,
//           itemBuilder: (context, index) => LeaderboardCard(
//             user: others[index],
//             index: index + 4,
//           ),
//         ),
//       ],
//     );
//   }
// }
