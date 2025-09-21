import 'package:mini_ecomerceapp/model/product_model.dart';

abstract class ProductState {}
class ProductInitial extends ProductState {}
class Dataloading extends ProductState {}

class Dataloaded extends ProductState {
  final List<Product> products;
  Dataloaded(this.products);
}

class Datafeild extends ProductState {
  final String messageerror;
Datafeild ({required this.messageerror});

}

