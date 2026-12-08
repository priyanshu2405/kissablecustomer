import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:kissable_userapp/src/features/auth/login/login_view.dart';
import 'package:kissable_userapp/app_e_commerce/controller/products/products_controller.dart';
import 'package:kissable_userapp/app_e_commerce/model/product_list_model.dart';
import 'package:kissable_userapp/app_e_commerce/screen/products/products_details_screen.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/button.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:shimmer/shimmer.dart';


/*class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final ProductsController productsController = Get.put(ProductsController());
  late ScrollController _scrollController;

  // @override
  // void initState() {
  //   super.initState();
  //   _scrollController = ScrollController();
  //   _scrollController.addListener(_onScroll);
  //
  //   // Load categories and select first one
  //   productsController.getCategories().then((_) {
  //     if (productsController.getCategoriesModel.value.data != null &&
  //         productsController.getCategoriesModel.value.data!.isNotEmpty) {
  //       setState(() {
  //         productsController.selectedPetType =
  //             productsController.getCategoriesModel.value.data![0].id ?? 0;
  //       });
  //       productsController.getSubCategories(productsController.selectedPetType);
  //     }
  //   });
  // }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await productsController.getCategories();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200.0) {
      // Load more when user scrolls near the bottom (200px before end)
      productsController.loadMoreProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: CommonText.regular(
      //     S.current.products,
      //     size: 18,
      //     color: context.colorScheme.secondary,
      //   ),
      //   actions: [
      //     // InkWell(
      //     //   onTap: () {
      //     //     // Search action
      //     //   },
      //     //   child: Icon(Icons.search, color: context.colorScheme.secondary),
      //     // ),
      //     // Gap(10),
      //     InkWell(
      //       onTap: () {
      //         Get.to(()=>MyCartScreen());
      //       },
      //       child: Icon(
      //         Icons.shopping_cart_outlined,
      //         color: context.colorScheme.secondary,
      //       ),
      //     ),
      //     Gap(10),
      //   ],
      // ),
      // drawer: DrawerView(),

      body: Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child:
                  productsController.isGetCategories.value &&
                          productsController.getCategoriesModel.value.data ==
                              null
                      ? _buildCategoriesShimmer()
                      : Row(
                        children: List.generate(
                          productsController
                                  .getCategoriesModel
                                  .value
                                  .data
                                  ?.length ??
                              0,
                          (index) {
                            final category =
                                productsController
                                    .getCategoriesModel
                                    .value
                                    .data?[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 11.0),
                              child: _buildPetTypeButton(
                                category?.category ?? "",
                                category?.id ?? 0,
                              ),
                            );
                          },
                        ),
                      ),
            ),
            Gap(16),
            // Container(
            //   height: 50,
            //   color: context.colorScheme.onSecondaryFixedVariant,
            //   child: Padding(
            //     padding: const EdgeInsets.symmetric(vertical: 10.0),
            //     child:
            //         productsController.isGetCategories.value &&
            //                 productsController
            //                         .getSubCategoriesModel
            //                         .value
            //                         .data ==
            //                     null
            //             ? _buildSubCategoriesShimmer()
            //             : ListView.builder(
            //               scrollDirection: Axis.horizontal,
            //               padding: const EdgeInsets.symmetric(horizontal: 16),
            //               itemCount:
            //                   productsController
            //                       .getSubCategoriesModel
            //                       .value
            //                       .data
            //                       ?.length ??
            //                   0,
            //               itemBuilder: (context, index) {
            //                 final subCategory =
            //                     productsController
            //                         .getSubCategoriesModel
            //                         .value
            //                         .data?[index];
            //                 return Padding(
            //                   padding: const EdgeInsets.only(right: 12),
            //                   child: _buildCategoryChip(
            //                     subCategory?.subcategory ?? "",
            //                     subCategory?.id ?? 0,
            //                   ),
            //                 );
            //               },
            //             ),
            //   ),
            // ),
            Container(
              height: 50,
              color: context.colorScheme.onSecondaryFixedVariant,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child:
                productsController.isGetCategories.value &&
                    productsController
                        .getSubCategoriesModel
                        .value
                        .data ==
                        null
                    ? _buildSubCategoriesShimmer()
                    : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount:
                  (productsController
                      .getSubCategoriesModel
                      .value
                      .data
                      ?.length ??
                      0) + 1, // Add 1 for "All" chip
                  itemBuilder: (context, index) {
                    // First item is "All"
                    if (index == 0) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: _buildCategoryChip("All", 0),
                      );
                    }

                    // Adjust index for subcategories (subtract 1)
                    final subCategory =
                    productsController
                        .getSubCategoriesModel
                        .value
                        .data?[index - 1];
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: _buildCategoryChip(
                        subCategory?.subcategory ?? "",
                        subCategory?.id ?? 0,
                      ),
                    );
                  },
                ),
              ),
            ),
            Gap(16),

            Expanded(
              child:
                  productsController.isGetCategories.value ||
                          productsController.isGetProductList.value
                      ? Center(child: CircularProgressIndicator())
                      : (productsController.getProductListModel.value.data ==
                              null ||
                          productsController
                              .getProductListModel
                              .value
                              .data!
                              .isEmpty)
                      ? _buildEmptyState()
                      : RefreshIndicator(
                        onRefresh: () => productsController.refreshProducts(),
                        child: GridView.builder(
                          controller: _scrollController,
                          padding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 80, // Extra space for loading indicator
                          ),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.60,
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 10,
                              ),
                          itemCount:
                              (productsController
                                      .getProductListModel
                                      .value
                                      .data
                                      ?.length ??
                                  0) +
                              (productsController.hasMoreProducts ? 1 : 0),
                          itemBuilder: (context, index) {
                            // Show loading indicator at the end if there are more products
                            if (index ==
                                productsController
                                    .getProductListModel
                                    .value
                                    .data!
                                    .length) {
                              return Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child:
                                      productsController.isLoadingMore.value
                                          ? CircularProgressIndicator()
                                          : SizedBox(),
                                ),
                              );
                            }

                            return InkWell(
                              onTap: () {
                                Get.to(
                                  () => ProductsDetailsScreen(
                                    productId:
                                        productsController
                                            .getProductListModel
                                            .value
                                            .data?[index]
                                            .id ??
                                        0,
                                  ),
                                );
                              },
                              child: _buildProductCard(
                                productsController
                                    .getProductListModel
                                    .value
                                    .data![index],
                                index,
                              ),
                            );
                          },
                        ),
                      ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildCategoriesShimmer() {
    return Row(
      children: List.generate(2, (index) {
        return Padding(
          padding: const EdgeInsets.only(right: 11.0),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 35,
              width: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSubCategoriesShimmer() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 30,
              width: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPetTypeButton(String type, int categoryId) {
    return Obx(() {
      final isSelected = productsController.selectedPetType.value == categoryId;
      return GestureDetector(
        onTap: () {
          // Only allow selection if not already selected
          if (productsController.selectedPetType.value != categoryId) {
            setState(() {
              productsController.selectedPetType.value = categoryId;
            });
            // Fetch subcategories when a category is selected
            productsController.getSubCategories(categoryId);
          }
        },
        child: Container(
          decoration: BoxDecoration(
            color:
                isSelected ? context.colorScheme.primary : Colors.transparent,
            border: Border.all(
              color:
                  isSelected
                      ? context.colorScheme.primary
                      : context.colorScheme.onSurface,
              width: 1.3,
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 17),
            child: Center(
              child: CommonText.medium(
                type,
                size: 12,
                color:
                    isSelected
                        ? context.colorScheme.secondary
                        : context.colorScheme.onSurface,
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildCategoryChip(String category, int categoryId) {
    return Obx(() {
      final isSelected =
          productsController.selectedCategory.value == categoryId;
      return GestureDetector(
        onTap: () {
          setState(() {
            productsController.selectedCategory.value = categoryId;
          });
          productsController.getProductList(
            productsController.selectedPetType.value,
            productsController.selectedCategory.value,
            resetList: true,
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color:
                isSelected ? context.colorScheme.primary : Colors.transparent,
            border: Border.all(
              color:
                  isSelected
                      ? context.colorScheme.primary
                      : context.colorScheme.onSurface,
              width: 1.3,
            ),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Center(
            child: CommonText.medium(
              category,
              size: 12,
              color: isSelected ? Colors.white : Colors.black87,
            ),
          ),
        ),
      );
    });
  }

  Widget _buildProductCard(Product product, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image and Favorite
        Stack(
          children: [
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: context.colorScheme.secondary,
                borderRadius: BorderRadius.circular(2),
                border: Border.all(color: context.colorScheme.onPrimaryFixed),
              ),
              child: Image.network(
                product.image ?? "", // In case image is null
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(
                      Icons.broken_image,
                      size: 40,
                      color: Colors.grey,
                    ),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(child: CircularProgressIndicator());
                },
              ),
            ),
            // Positioned(
            //   top: 8,
            //   right: 8,
            //   child: Obx(() {
            //     bool isFav =
            //         productsController.favoriteMap[product.id] ?? false;
            //     return GestureDetector(
            //       onTap: () {
            //         productsController.toggleFavorite(product.id ?? 0);
            //       },
            //       child: Container(
            //         padding: const EdgeInsets.all(6),
            //         decoration: BoxDecoration(
            //           color: Colors.white,
            //           shape: BoxShape.circle,
            //           border: Border.all(
            //             color: context.colorScheme.inverseSurface,
            //           ),
            //         ),
            //         child: Icon(
            //           isFav ? Icons.favorite : Icons.favorite_border,
            //           color: context.colorScheme.primary,
            //           size: 15,
            //         ),
            //       ),
            //     );
            //   }),
            // ),
          ],
        ),

        // Product Details
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText.medium(
                product.name ?? "",
                size: 12,
                color: Colors.black87,
                maxLines: 2,
              ),
              Gap(6),
              Row(
                children: [
                  product.oferPrice == null
                      ? CommonText.bold(
                        '\$ ${product.price}',
                        size: 16,
                        color: context.colorScheme.onSurface,
                      )
                      : CommonText.bold(
                        '\$ ${product.oferPrice}',
                        size: 16,
                        color: context.colorScheme.onSurface,
                      ),
                  const SizedBox(width: 8),
                  product.oferPrice == null
                      ? SizedBox()
                      : CommonText.medium(
                        '\$ ${product.price}',
                        size: 12,
                        color: context.colorScheme.onInverseSurface,
                        decoration: TextDecoration.lineThrough,
                      ),
                ],
              ),
              Gap(6),
              Padding(
                padding: const EdgeInsets.only(right: 50.0),
                child: Obx(() {
                  int totalQty = productsController.getProductListModel.value.data?[index].totalQty ?? 0;
                  String offerPrice = "${productsController.getProductListModel.value.data?[index].oferPrice ?? ''}";
                  String price = productsController.getProductListModel.value.data?[index].price ?? '';
                  String finalPrice = '';

                  if(productsController.getProductListModel.value.data?[index].oferPrice == null ||
                      productsController.getProductListModel.value.data?[index].oferPrice == 0){
                    finalPrice = price;
                  }else{
                    finalPrice = offerPrice;
                  }
                  bool isOutOfStock = totalQty <= 0;
                  print("isOutOfStock : ${isOutOfStock}");
                  return PrimaryButton(
                    isLoading: productsController.isAddToCartList[index],
                    fontSize: 13,
                    padding: EdgeInsets.symmetric(vertical: 5),
                    onPressed:
                        isOutOfStock
                            ? null // Disable button
                            : () {
                              final token = (GetStorage().read('access_token') ?? '').toString().trim();
                              if (token.isEmpty) {
                                Get.to(() => LoginView());
                                return;
                              }
                              productsController.addToCart(
                                "${productsController.getProductListModel.value.data?[index].id}",
                                "${productsController.getProductListModel.value.data?[index].name}",
                                finalPrice,
                                "${productsController.getProductListModel.value.data?[index].image}",
                                index,
                              );
                            },
                    label: S.current.add_to_cart,
                  );
                }),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 80, color: Colors.grey[400]),
          Gap(16),
          CommonText.medium(
            'No Products Found',
            size: 18,
            color: Colors.grey[600]!,
          ),
          Gap(8),
          CommonText.regular(
            'No products available in this category',
            size: 14,
            color: Colors.grey[500]!,
          ),
        ],
      ),
    );
  }
}*/





class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final ProductsController productsController = Get.put(ProductsController());
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      productsController.resetState();
      await productsController.getCategories();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200.0) {
      productsController.loadMoreProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(16),

            // ── Pet type (category) buttons ─────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: productsController.isGetCategories.value &&
                  productsController.getCategoriesModel.value.data == null
                  ? _buildCategoriesShimmer()
                  : Row(
                children: List.generate(
                  productsController.getCategoriesModel.value.data?.length ?? 0,
                      (index) {
                    final category =
                    productsController.getCategoriesModel.value.data?[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 11.0),
                      child: _buildPetTypeButton(
                        category?.category ?? "",
                        category?.id ?? 0,
                      ),
                    );
                  },
                ),
              ),
            ),

            Gap(16),

            // ── Subcategory chips ───────────────────────────────────────────
            Container(
              height: 50,
              color: context.colorScheme.onSecondaryFixedVariant,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: productsController.isGetSubCategories.value ||
                    productsController.getSubCategoriesModel.value.data == null
                    ? _buildSubCategoriesShimmer()
                    : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount:
                  (productsController.getSubCategoriesModel.value.data?.length ?? 0) + 1,
                  itemBuilder: (context, index) {
                    // index 0 = "All" chip
                    if (index == 0) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: _buildCategoryChip("All", 0),
                      );
                    }
                    final subCategory =
                    productsController.getSubCategoriesModel.value.data?[index - 1];
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: _buildCategoryChip(
                        subCategory?.subcategory ?? "",
                        subCategory?.id ?? 0,
                      ),
                    );
                  },
                ),
              ),
            ),

            // ── Slim progress bar during filter changes ─────────────────────
            // Only shown when switching category/subcategory (not on first load).
            // Grid stays visible underneath — no full-screen wipe.
            if (productsController.isFilteringProducts.value)
              const LinearProgressIndicator(minHeight: 2),

            Gap(16),

            // ── Product grid ────────────────────────────────────────────────
            Expanded(
              child: (productsController.isGetProductList.value || productsController.isGetCategories.value || productsController.isGetSubCategories.value)
              // First-ever load: grid is empty, centered spinner is correct
                  ? const Center(child: CircularProgressIndicator())
                  : (productsController.getProductListModel.value.data == null ||
                  productsController.getProductListModel.value.data!.isEmpty)
                  ? _buildEmptyState()
                  : RefreshIndicator(
                onRefresh: () => productsController.refreshProducts(),
                child: GridView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.only(
                    left: 16,
                    right: 16,
                    bottom: 80,
                  ),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.60,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: (productsController
                      .getProductListModel.value.data?.length ??
                      0) +
                      (productsController.hasMoreProducts ? 1 : 0),
                  itemBuilder: (context, index) {
                    // Pagination spinner cell at the very end
                    if (index ==
                        productsController.getProductListModel.value.data!.length) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: productsController.isLoadingMore.value
                              ? const CircularProgressIndicator()
                              : const SizedBox(),
                        ),
                      );
                    }

                    return InkWell(
                      onTap: () {
                        Get.to(() => ProductsDetailsScreen(
                          productId: productsController
                              .getProductListModel
                              .value
                              .data?[index]
                              .id ??
                              0,
                        ));
                      },
                      child: _buildProductCard(
                        productsController.getProductListModel.value.data![index],
                        index,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  // ── Shimmers ───────────────────────────────────────────────────────────────

  Widget _buildCategoriesShimmer() {
    return Row(
      children: List.generate(2, (index) {
        return Padding(
          padding: const EdgeInsets.only(right: 11.0),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 35,
              width: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSubCategoriesShimmer() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 30,
              width: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        );
      },
    );
  }

  // ── Category (pet type) buttons ────────────────────────────────────────────

  Widget _buildPetTypeButton(String type, int categoryId) {
    return Obx(() {
      final isSelected = productsController.selectedPetType.value == categoryId;
      return GestureDetector(
        onTap: () {
          if (productsController.selectedPetType.value != categoryId) {
            productsController.selectedPetType.value = categoryId;
            // selectedCategory is reset to 0 inside getSubCategories
            productsController.getSubCategories(categoryId);
          }
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? context.colorScheme.primary : Colors.transparent,
            border: Border.all(
              color: isSelected
                  ? context.colorScheme.primary
                  : context.colorScheme.onSurface,
              width: 1.3,
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 17),
            child: Center(
              child: CommonText.medium(
                type,
                size: 12,
                color: isSelected
                    ? context.colorScheme.secondary
                    : context.colorScheme.onSurface,
              ),
            ),
          ),
        ),
      );
    });
  }

  // ── Subcategory chips ──────────────────────────────────────────────────────

  Widget _buildCategoryChip(String category, int categoryId) {
    return Obx(() {
      final isSelected = productsController.selectedCategory.value == categoryId;
      return GestureDetector(
        onTap: () {
          if (productsController.selectedCategory.value != categoryId) {
            productsController.selectedCategory.value = categoryId;
            productsController.getProductList(
              productsController.selectedPetType.value,
              categoryId,
              resetList: true,
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: isSelected ? context.colorScheme.primary : Colors.transparent,
            border: Border.all(
              color: isSelected
                  ? context.colorScheme.primary
                  : context.colorScheme.onSurface,
              width: 1.3,
            ),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Center(
            child: CommonText.medium(
              category,
              size: 12,
              color: isSelected ? Colors.white : Colors.black87,
            ),
          ),
        ),
      );
    });
  }

  // ── Product card ───────────────────────────────────────────────────────────

  Widget _buildProductCard(Product product, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: context.colorScheme.secondary,
                borderRadius: BorderRadius.circular(2),
                border: Border.all(color: context.colorScheme.onPrimaryFixed),
              ),
              child: Image.network(
                product.image ?? "",
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText.medium(
                product.name ?? "",
                size: 12,
                color: Colors.black87,
                maxLines: 2,
              ),
              Gap(6),
              Row(
                children: [
                  product.oferPrice == null
                      ? CommonText.bold(
                    '\$ ${product.price}',
                    size: 16,
                    color: context.colorScheme.onSurface,
                  )
                      : CommonText.bold(
                    '\$ ${product.oferPrice}',
                    size: 16,
                    color: context.colorScheme.onSurface,
                  ),
                  const SizedBox(width: 8),
                  product.oferPrice == null
                      ? const SizedBox()
                      : CommonText.medium(
                    '\$ ${product.price}',
                    size: 12,
                    color: context.colorScheme.onInverseSurface,
                    decoration: TextDecoration.lineThrough,
                  ),
                ],
              ),
              Gap(6),
              Padding(
                padding: const EdgeInsets.only(right: 50.0),
                child: Obx(() {
                  // Bounds check — list may be mid-update during pagination
                  if (index >= productsController.isAddToCartList.length ||
                      productsController.getProductListModel.value.data == null ||
                      index >= productsController.getProductListModel.value.data!.length) {
                    return const SizedBox();
                  }

                  final item = productsController.getProductListModel.value.data![index];
                  final int totalQty = item.totalQty ?? 0;
                  final bool isOutOfStock = totalQty <= 0;

                  final String finalPrice =
                  (item.oferPrice == null || item.oferPrice == 0)
                      ? (item.price ?? '')
                      : '${item.oferPrice}';

                  return PrimaryButton(
                    isLoading: productsController.isAddToCartList[index],
                    fontSize: 13,
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    onPressed: isOutOfStock
                        ? null
                        : () {
                      final token =
                      (GetStorage().read('access_token') ?? '')
                          .toString()
                          .trim();
                      if (token.isEmpty) {
                        Get.to(() => LoginView());
                        return;
                      }
                      productsController.addToCart(
                        '${item.id}',
                        '${item.name}',
                        finalPrice,
                        '${item.image}',
                        index,
                      );
                    },
                    label: S.current.add_to_cart,
                  );
                }),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Empty state ────────────────────────────────────────────────────────────

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 80, color: Colors.grey[400]),
          Gap(16),
          CommonText.medium('No Products Found', size: 18, color: Colors.grey[600]!),
          Gap(8),
          CommonText.regular(
            'No products available in this category',
            size: 14,
            color: Colors.grey[500]!,
          ),
        ],
      ),
    );
  }
}
