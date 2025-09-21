import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_ecomerceapp/network/api_service.dart';
import 'package:mini_ecomerceapp/cubit/product_state.dart';
import 'package:mini_ecomerceapp/network/rebo.dart';

class ProductCubit extends Cubit<ProductState> {
  

  ProductCubit() : super(ProductInitial());
  Future<void> fetchProducts() async {
    try {
      emit(Dataloading());
      final products = await ProductRepository().getProducts();
      emit(Dataloaded(products));
    } catch (e) {
      emit(Datafeild(messageerror: e.toString()));
      print(e);
    }
  }
}
