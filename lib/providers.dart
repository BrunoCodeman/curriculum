import 'package:curriculum/constants.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'providers.g.dart';

@riverpod
Map<String, dynamic> userData(UserDataRef ref) {
  return personalData;
}
