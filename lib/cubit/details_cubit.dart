import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_ecomerceapp/cubit/details_state.dart';
import 'package:mini_ecomerceapp/network/rebo.dart';

class DetailsCubit extends Cubit<DetailsState> {
  DetailsCubit():super(Detailsinitial());
  Future<void> gey_broduct_by_id( int id) async{
    try {
        emit(Detailsloding());
      final product = await ProductRepository().getbroductbyid(id);
      emit(Detailsloded(product:product ));
    } catch (e) {
          emit(Detailserror(error: e.toString()));
      print(e);
    }

  }

}