import 'package:ecommerce/features/auth/data/models/user_model.dart';
import 'package:ecommerce/features/auth/domin/entities/user.dart';

extension UserMapper on UserModel {
  User get toEntite => User(name: name, email: email, role: role);
  }
