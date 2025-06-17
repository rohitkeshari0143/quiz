import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  const UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.imageUrl,
    required this.bio,
    required this.points,
    required this.isOnline,
    required this.recentLanguage,
    required this.registeredAt,
    required this.lastSeenAt,
  });

  final String uid;
  final String name;
  final String email;
  final String? imageUrl;
  final String bio;
  final int points;
  final bool isOnline;
  final String? recentLanguage;
  final String registeredAt;
  final String lastSeenAt;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'],
      name: json['name'],
      email: json['email'],
      imageUrl: json['imageUrl'],
      bio: json['bio'],
      points: json['points'],
      isOnline: json['isOnline'] == 'true', // to convert the string we get from Firebase to bool -MG
      recentLanguage: json['recentLanguage'],
      registeredAt: json['registeredAt'],
      lastSeenAt: json['lastSeenAt'] is Timestamp
          ? (json['lastSeenAt'] as Timestamp).toDate().toIso8601String()
          : (json['lastSeenAt'] ?? ''), // to convert the TimeStamp value we get from Firebase to string -MG
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'imageUrl': imageUrl,
      'bio': bio,
      'points': points,
      'isOnline': isOnline,
      'recentLanguage': recentLanguage,
      'registeredAt': registeredAt,
      'lastSeenAt': lastSeenAt,
    };
  }

  UserModel copyWith({
    String? uid,
    String? name,
    String? email,
    String? imageUrl,
    String? bio,
    int? points,
    bool? isOnline,
    String? recentLanguage,
    String? registeredAt,
    String? lastSeenAt,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      imageUrl: imageUrl ?? this.imageUrl,
      bio: bio ?? this.bio,
      points: points ?? this.points,
      isOnline: isOnline ?? this.isOnline,
      recentLanguage: recentLanguage ?? this.recentLanguage,
      registeredAt: registeredAt ?? this.registeredAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    );
  }
}
