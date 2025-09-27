import 'dart:convert';

import 'package:http/http.dart';
import 'package:mini_ecomerceapp/model/details_model.dart';
import 'package:mini_ecomerceapp/model/product_model.dart';

class ApiService {
  Future<List<Product>> fexhdata(String complet) async {
    final url = Uri.parse("https://dummyjson.com/$complet");
    final response = await get(url);
    final products = jsonDecode(response.body);
    final List productsJson = products["products"];
    return productsJson.map((e) => Product.fromJson(e)).toList();
  }

  Future<ProductModel> getdata_byid(int id) async {
    final url = Uri.parse("https://dummyjson.com/products/$id");
    final response = await get(url);
    final data = jsonDecode(response.body);
  return   ProductModel.fromJson(data);
  }
}
