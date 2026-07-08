import 'package:bloc/bloc.dart';
import 'package:fruit_ecommerce_app/features/auth/domain/repos/auth_repo.dart';
import 'package:meta/meta.dart';

part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit(this.authRepo) : super(ForgetPasswordInitial());
  final AuthRepo authRepo;

  Future <void> forgetpassword({required String email})async{
    emit(ForgetPasswordLoading());
  final result= await authRepo.forgetpassword(email:email );
     result.fold((faluire)=>emit(ForgetPasswordFaliure(errMessage: faluire.message)),
      (succes)=>emit(ForgetPasswordSucccess()));
  }
}
