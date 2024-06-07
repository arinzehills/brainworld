import 'package:flutter/material.dart';

class User {
  // final String role;

  final String id;
  final String full_name;
  final String email;
  final String address;
  final String? phone;
  final String? profilePicture;
  final String? password;
  final String? bio;
  final String? about;
  final bool? isVerified;
  List subscribers;
  String? token;

  User(
      {required this.id,
      required this.full_name,
      required this.email,
      required this.address,
      required this.isVerified,
      this.phone,
      this.profilePicture,
      this.password,
      this.bio,
      this.about,
      this.token,
      this.subscribers = const []});
  static User fromJson(Map<String, dynamic> json) => User(
        id: json['_id'],
        full_name: json['full_name'],
        profilePicture: json['profilePicture'],
        email: json['email'],
        phone: json['phone'],
        isVerified: json['isVerified'] ?? false,
        address: json['address'] ?? '',
        token: json['token'],
        bio: json['bio'] ?? "No Bio added",
        about: json['about'] ?? "No Information About This User Added",
        subscribers: json['subscribers'],
      );
  Map<String, Object?> toJson() => {
        // 'id': id,
        'full_name': full_name,
        'email': email,
        'profilePicture': profilePicture,
        'password': password,
        'isVerified': isVerified,
        'token': token,
      };
}
