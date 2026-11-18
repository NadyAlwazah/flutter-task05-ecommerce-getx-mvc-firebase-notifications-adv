// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String? id;
  final String name;
  final String email;
  final String avatar;
  final String commercialName;
  final String commercialAccount;
  final String? storeLicense;

  const UserModel({
    this.id,
    required this.name,
    required this.email,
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
      'commercialName': commercialName,
      'commercialAccount': commercialAccount,
    };

    if (id != null) {
      data['id'] = id;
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
    String? avatar,
    String? commercialName,
    String? commercialAccount,
    String? storeLicense,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      commercialName: commercialName ?? this.commercialName,
      commercialAccount: commercialAccount ?? this.commercialAccount,
      storeLicense: storeLicense ?? this.storeLicense,
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'email': email,
    'commercial_name': commercialName,
    'commercial_account': commercialAccount,
    'store_license_path': storeLicense,
  };

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
    name: map['name'] as String? ?? '',
    email: map['email'] as String? ?? '',
    avatar: map['avatar'] as String? ?? '',
    commercialName: map['commercial_name'] as String? ?? '',
    commercialAccount: map['commercial_account'] as String? ?? '',
    storeLicense: map['store_license_path'] as String?,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    avatar,
    commercialName,
    commercialAccount,
    storeLicense,
  ];
}
