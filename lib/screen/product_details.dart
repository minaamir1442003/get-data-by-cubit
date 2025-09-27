import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_ecomerceapp/cubit/details_cubit.dart';
import 'package:mini_ecomerceapp/cubit/details_state.dart';

class ProductDetails extends StatefulWidget {
final  int id;
   ProductDetails({super.key,required this.id});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      
      child: Scaffold(
        backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
        body: BlocProvider(
          create: (context) => DetailsCubit()..gey_broduct_by_id(widget.id),
          child: BlocBuilder<DetailsCubit, DetailsState>(
            builder: (context, state) {
              if (state is Detailsloding) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is Detailsloded) {
                final product = state.product;
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(
                        product.thumbnail,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),

                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    product.title,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Text(
                                  "\$${product.price}",
                                  style: const TextStyle(
                                    fontSize: 22,
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber),
                                Text(product.rating.toString()),
                                const Spacer(),
                                Text("Stock: ${product.stock}"),
                              ],
                            ),
                            const SizedBox(height: 16),

                            Text(
                              product.description,
                              style: const TextStyle(fontSize: 16),
                            ),
                            const Divider(height: 32),

                            _buildDetailRow("Category", product.category),
                            _buildDetailRow("Brand", product.brand),
                            _buildDetailRow("SKU", product.sku),
                            _buildDetailRow("Weight", "${product.weight} g"),
                            _buildDetailRow(
                                "Dimensions",
                                "${product.dimensions.width} x "
                                "${product.dimensions.height} x "
                                "${product.dimensions.depth} cm"),
                            _buildDetailRow(
                                "Warranty", product.warrantyInformation),
                            _buildDetailRow(
                                "Shipping", product.shippingInformation),
                            _buildDetailRow("Availability",
                                product.availabilityStatus),
                            _buildDetailRow("Return Policy", product.returnPolicy),
                            _buildDetailRow("Min Order",
                                product.minimumOrderQuantity.toString()),

                            const Divider(height: 32),

                            Wrap(
                              spacing: 8,
                              children: product.tags
                                  .map((tag) => Chip(label: Text(tag)))
                                  .toList(),
                            ),

                            const Divider(height: 32),

                            const Text(
                              "Customer Reviews",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            ...product.reviews.map(
                              (review) => Card(
                                margin: const EdgeInsets.symmetric(vertical: 6),
                                child: ListTile(
                                  leading: const Icon(Icons.person),
                                  title: Text(review.reviewerName),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.star,
                                              color: Colors.amber, size: 18),
                                          Text(review.rating.toString()),
                                        ],
                                      ),
                                      Text(review.comment),
                                    ],
                                  ),
                                  trailing: Text(
                                    review.date.toLocal().toString().split(" ")[0],
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ),
                            ),

                            const Divider(height: 32),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Barcode: ${product.meta.barcode}"),
                                const SizedBox(height: 10),
                                Image.network(
                                  product.meta.qrCode,
                                  width: 100,
                                  height: 100,
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              } else if (state is Detailserror) {
                return Center(child: Text("Error: ${state.error}"));
              } else {
                return const Center(child: Text("Press button to load products"));
              }
            },
          ),
        ),
      ),
    );
  }
}
 Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            "$title: ",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
