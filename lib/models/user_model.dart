// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String? id;
  final String name;
  final String email;
  final String? password;
  final String avatar;

  final String commercialName;
  final String commercialAccount;
  final String? storeLicense;
  const UserModel({
    this.id,
    required this.name,
    required this.email,
    this.password,
    required this.avatar,
    required this.commercialName,
    required this.commercialAccount,
    this.storeLicense,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      password: json['password'],
      avatar: json['avatar'] ?? '',
      commercialName: json['commercialName'] ?? '',
      commercialAccount: json['commercialAccount'] ?? '',
      storeLicense: json['storeLicense'],
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'name': name,
      'email': email,
      'avatar': avatar,
    };

    if (id != null) {
      data['id'] = id;
    }

    if (password != null) {
      data['password'] = password;
    }

    if (storeLicense != null) {
      data['storeLicense'] = storeLicense;
    }

    return data;
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? password,
    String? avatar,
    String? commercialName,
    String? commercialAccount,
    String? storeLicense,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      avatar: avatar ?? this.avatar,
      commercialName: commercialName ?? this.commercialName,
      commercialAccount: commercialAccount ?? this.commercialAccount,
      storeLicense: storeLicense ?? this.storeLicense,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    password,
    avatar,
    commercialName,
    commercialAccount,
    storeLicense,
  ];
}
