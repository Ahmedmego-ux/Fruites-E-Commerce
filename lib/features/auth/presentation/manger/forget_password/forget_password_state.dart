part of 'forget_password_cubit.dart';

@immutable
sealed class ForgetPasswordState {}

final class ForgetPasswordInitial extends ForgetPasswordState {}
final class ForgetPasswordLoading extends ForgetPasswordState {}
final class ForgetPasswordSucccess extends ForgetPasswordState {}
final class ForgetPasswordFaliure extends ForgetPasswordState {
  final String errMessage;

  ForgetPasswordFaliure({required this.errMessage});
}
