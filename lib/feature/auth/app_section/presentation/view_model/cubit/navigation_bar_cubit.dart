import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class NavigationBarCubit extends Cubit<int> {
  NavigationBarCubit() : super(0);

  void changeNavigationIndex(int index) {
    emit(index);
  }
}
