import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_ecomerceapp/cubit/product_cubit.dart';
import 'package:mini_ecomerceapp/cubit/product_state.dart';
import 'package:mini_ecomerceapp/screen/product/widget/ProductCard.dart';
import 'package:shimmer/shimmer.dart';

class Producut extends StatefulWidget {
  const Producut({super.key});

  @override
  State<Producut> createState() => _ProducutState();
}

class _ProducutState extends State<Producut> {
  static const List<String> categorys = [
    "products",
    "products/category/smartphones",
    "products/category/laptops",
    "products/category/fragrances",
    "products/category/skincare",
    "products/category/groceries",
    "products/category/home-decoration",
  ];
  int index = 0;
  late String categoryselect;

  @override
  void initState() {
    super.initState();
    categoryselect = categorys[index];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => ProductCubit()..fetchProducts(categoryselect),
        child: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            if (state is Dataloading) {
              return GridView.builder(
                padding: const EdgeInsets.all(10),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                  childAspectRatio: 0.75,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                        vertical: 20,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  );
                },
              );
            } else if (state is Dataloaded) {
              final products = state.products;

              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    floating: true,
                    expandedHeight: 80,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Padding(
                        padding: const EdgeInsets.only(top: 60, left: 10),
                        child: SizedBox(
                          height: 10,
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      index = 0;
                                      categoryselect = categorys[index];
                                    });
                                    context.read<ProductCubit>().fetchProducts(
                                      categoryselect,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(30),
                                      color:
                                          index == 0
                                              ? Colors.black
                                              : Colors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30.0,
                                        vertical: 10,
                                      ),
                                      child: Center(
                                        child: Text(
                                          "All",
                                          style: TextStyle(
                                            color:
                                                index == 0
                                                    ? Colors.white
                                                    : Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      index = 1;
                                      categoryselect = categorys[index];
                                    });
                                    context.read<ProductCubit>().fetchProducts(
                                      categoryselect,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(30),
                                      color:
                                          index == 1
                                              ? Colors.black
                                              : Colors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30.0,
                                        vertical: 10,
                                      ),
                                      child: Center(
                                        child: Text(
                                          "smartphones",
                                          style: TextStyle(
                                            color:
                                                index == 1
                                                    ? Colors.white
                                                    : Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),

                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      index = 2;
                                      categoryselect = categorys[index];
                                    });
                                    context.read<ProductCubit>().fetchProducts(
                                      categoryselect,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(30),
                                      color:
                                          index == 2
                                              ? Colors.black
                                              : Colors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30.0,
                                        vertical: 10,
                                      ),
                                      child: Center(
                                        child: Text(
                                          "laptops",
                                          style: TextStyle(
                                            color:
                                                index == 2
                                                    ? Colors.white
                                                    : Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),

                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      index = 3;
                                      categoryselect = categorys[index];
                                    });
                                    context.read<ProductCubit>().fetchProducts(
                                      categoryselect,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(30),
                                      color:
                                          index == 3
                                              ? Colors.black
                                              : Colors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30.0,
                                        vertical: 10,
                                      ),
                                      child: Center(
                                        child: Text(
                                          "fragrances",
                                          style: TextStyle(
                                            color:
                                                index == 3
                                                    ? Colors.white
                                                    : Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),

                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      index = 4;
                                      categoryselect = categorys[index];
                                    });
                                    context.read<ProductCubit>().fetchProducts(
                                      categoryselect,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(30),
                                      color:
                                          index == 4
                                              ? Colors.black
                                              : Colors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30.0,
                                        vertical: 10,
                                      ),
                                      child: Center(
                                        child: Text(
                                          "skincare",
                                          style: TextStyle(
                                            color:
                                                index == 4
                                                    ? Colors.white
                                                    : Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),

                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      index = 5;
                                      categoryselect = categorys[index];
                                    });
                                    context.read<ProductCubit>().fetchProducts(
                                      categoryselect,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(30),
                                      color:
                                          index == 5
                                              ? Colors.black
                                              : Colors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30.0,
                                        vertical: 10,
                                      ),
                                      child: Center(
                                        child: Text(
                                          "groceries",
                                          style: TextStyle(
                                            color:
                                                index == 5
                                                    ? Colors.white
                                                    : Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),

                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      index = 6;
                                      categoryselect = categorys[index];
                                    });
                                    context.read<ProductCubit>().fetchProducts(
                                      categoryselect,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(30),
                                      color:
                                          index == 6
                                              ? Colors.black
                                              : Colors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30.0,
                                        vertical: 10,
                                      ),
                                      child: Center(
                                        child: Text(
                                          "home-decoration",
                                          style: TextStyle(
                                            color:
                                                index == 6
                                                    ? Colors.white
                                                    : Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(10),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final product = products[index];
                        return ProductCard(product: product);
                      }, childCount: products.length),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 5,
                            mainAxisSpacing: 5,
                            childAspectRatio: 0.75,
                          ),
                    ),
                  ),
                ],
              );
            } else if (state is Datafeild) {
              return Center(child: Text("Error: ${state.messageerror}"));
            } else {
              return const Center(child: Text("Press button to load products"));
            }
          },
        ),
      ),
    );
  }
}
