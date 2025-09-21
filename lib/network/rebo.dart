import 'package:mini_ecomerceapp/network/api_service.dart';
import 'package:mini_ecomerceapp/model/details_model.dart';
import 'package:mini_ecomerceapp/model/product_model.dart';

class ProductRepository {

  Future<List<Product>> getProducts() async {
    try {
      final products_come = await ApiService().fexhdata();
      return products_come;
    } catch (e) {
      throw Exception("Failed to fetch products: $e");
    }
  }
  Future<ProductModel> getbroductbyid( int id) async {
    try {
      final products_id= await ApiService().getdata_byid(id);
      return products_id;
    } catch (e) {
      throw Exception("Failed to fetch products: $e");
    }
  }
}
