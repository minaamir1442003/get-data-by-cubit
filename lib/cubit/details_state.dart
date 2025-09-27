import 'package:mini_ecomerceapp/model/details_model.dart';

abstract class DetailsState {}

class Detailsinitial extends DetailsState {}

class Detailsloding extends DetailsState {}

class Detailsloded extends DetailsState {
  final ProductModel product;

  Detailsloded({required this.product});
}

class Detailserror extends DetailsState {
  String error;
  Detailserror({ required this.error});
}
