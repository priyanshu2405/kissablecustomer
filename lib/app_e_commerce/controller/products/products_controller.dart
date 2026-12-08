import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/model/add_to_cart_model.dart';
import 'package:kissable_userapp/app_e_commerce/model/get_categories_model.dart';
import 'package:kissable_userapp/app_e_commerce/model/get_sub_categories_model.dart';
import 'package:kissable_userapp/app_e_commerce/model/product_list_model.dart';
import 'package:kissable_userapp/app_e_commerce/screen/cart/my_cart_screen.dart';
import 'package:kissable_userapp/services/api_service.dart';




/*class ProductsController extends GetxController {
  RxInt selectedPetType = 0.obs;
  RxInt selectedCategory = 0.obs;
  int offset = 0; // MUST start from 0, not 10!
  int limit = 10; // Products per page
  bool hasMoreProducts = true;

  var isGetCategories = false.obs;
  var isGetProductList = false.obs;
  RxList<bool> isAddToCartList = <bool>[].obs;
  var isLoadingMore = false.obs;

  RxMap<int, bool> favoriteMap = <int, bool>{}.obs;

  void toggleFavorite(int productId) {
    favoriteMap[productId] = !(favoriteMap[productId] ?? false);
    debugPrint("favoriteMap : ${favoriteMap[productId]}");
  }

  Rx<GetCategoriesModel> getCategoriesModel = GetCategoriesModel().obs;
  Rx<GetSubCategoriesModel> getSubCategoriesModel = GetSubCategoriesModel().obs;
  Rx<GetProductListModel> getProductListModel = GetProductListModel().obs;
  Rx<AddToCartModel> addToCartModel = AddToCartModel().obs;

  Future<void> getCategories() async {
    try {
      isGetCategories.value = true;

      final response = await ApiService.post(
        endpoint: 'get-categories',
        isShow: false,
        body: {},
      );

      final data = GetCategoriesModel.fromJson(response);
      getCategoriesModel.value = data;

      if (data.data != null && data.data!.isNotEmpty) {
        selectedPetType.value = data.data![0].id ?? 0;
        await getSubCategories(selectedPetType.value);
      }

      debugPrint("Categories length: ${getCategoriesModel.value.data?.length ?? 0}");
    } catch (e) {
      debugPrint('Error fetching categories: $e');
    } finally {
      isGetCategories.value = false;
    }
  }

  Future<void> getSubCategories(int categoriesId) async {
    try {
      isGetCategories.value = true;
      // IMPORTANT: Reset to 0, not 10!
      offset = 0;
      hasMoreProducts = true;

      final response = await ApiService.post(
        endpoint: 'get-sub-categories/$categoriesId',
        isShow: false,
        body: {},
      );

      final data = GetSubCategoriesModel.fromJson(response);
      getSubCategoriesModel.value = data;

      if (data.data != null && data.data!.isNotEmpty) {
        await getProductList(categoriesId, selectedCategory.value, resetList: true);
      } else {
        getProductListModel.value = GetProductListModel();
        isAddToCartList.clear();
        debugPrint("No subcategories found for category: $categoriesId");
      }

      debugPrint("Subcategories length: ${getSubCategoriesModel.value.data?.length ?? 0}");
    } catch (e) {
      debugPrint('Error fetching subcategories: $e');
      getSubCategoriesModel.value = GetSubCategoriesModel();
      getProductListModel.value = GetProductListModel();
      isAddToCartList.clear();
    } finally {
      isGetCategories.value = false;
    }
  }

  Future<void> getProductList(
      int categoriesId,
      int subCategoryId, {
        bool resetList = false,
      }) async {
    try {
      if (resetList) {
        offset = 0; // Start from 0!
        hasMoreProducts = true;
        isGetProductList.value = true;
      } else {
        if (isLoadingMore.value || !hasMoreProducts) return;
        isLoadingMore.value = true;
      }

      var body = {
        "offset": offset,
        "category_id": categoriesId,
        "sub_category_id": subCategoryId
      };

      debugPrint("📤 Product list request: $body");

      final response = await ApiService.post(
        endpoint: 'product-list',
        isShow: false,
        body: body,
      );

      debugPrint("📥 Response: ${response['count']} products, total: ${response['total']}, next_offset: ${response['next_offset']}");

      final data = GetProductListModel.fromJson(response);
      final int count = ((response['count'] ?? 0) as num).toInt();
      final int total = ((response['total'] ?? 0) as num).toInt();
      final nextOffset = response['next_offset'];

      if (resetList) {
        // Replace entire list
        getProductListModel.value = data;

        // Initialize isAddToCartList with correct size
        isAddToCartList.value = List<bool>.filled(
          data.data?.length ?? 0,
          false,
        );
      } else {
        // Append to existing list
        if (data.data != null && data.data!.isNotEmpty) {
          final currentProducts = getProductListModel.value.data ?? [];
          getProductListModel.value = GetProductListModel(
            data: [...currentProducts, ...data.data!],
          );

          // Extend isAddToCartList (don't replace it!)
          isAddToCartList.addAll(
              List<bool>.filled(data.data!.length, false)
          );
        }
      }

      // Check if more products are available
      // Use API's next_offset or compare current count with total
      if (nextOffset == null) {
        hasMoreProducts = false;
        debugPrint("✅ No more products (next_offset is null)");
      } else if (data.data == null || data.data!.isEmpty) {
        hasMoreProducts = false;
        debugPrint("✅ No more products (empty data)");
      } else {
        // Increment offset by the number of items received
        offset += count;
        debugPrint("⏭️  Next offset will be: $offset");
      }

      debugPrint("📊 Total loaded: ${getProductListModel.value.data?.length ?? 0} / $total");
      debugPrint("🛒 Cart list size: ${isAddToCartList.length}");
    } catch (e) {
      debugPrint('❌ Error fetching products: $e');
      if (resetList) {
        getProductListModel.value = GetProductListModel();
        isAddToCartList.clear();
      }
    } finally {
      if (resetList) {
        isGetProductList.value = false;
      } else {
        isLoadingMore.value = false;
      }
    }
  }

  // Load more products on scroll
  Future<void> loadMoreProducts() async {
    if (!hasMoreProducts || isLoadingMore.value) {
      debugPrint("⏸️  Skip loading: hasMore=$hasMoreProducts, isLoading=${isLoadingMore.value}");
      return;
    }

    debugPrint("📜 Loading more products from offset: $offset");
    await getProductList(
      selectedPetType.value,
      selectedCategory.value,
      resetList: false,
    );
  }

  // Refresh product list
  Future<void> refreshProducts() async {
    debugPrint("🔄 Refreshing products...");
    offset = 0;
    hasMoreProducts = true;
    await getProductList(
      selectedPetType.value,
      selectedCategory.value,
      resetList: true,
    );
  }

  Future<void> addToCart(
      String id,
      String name,
      String finalPrice,
      String image,
      int index,
      ) async {
    try {
      // Validate index
      if (index < 0 || index >= isAddToCartList.length) {
        debugPrint('❌ Invalid index: $index (list size: ${isAddToCartList.length})');
        return;
      }

      isAddToCartList[index] = true;

      var body = {
        "id": id,
        "name": name,
        "price": finalPrice,
        "qty": "1",
        "image": image,
      };

      debugPrint("🛒 Adding to cart: $body");

      final response = await ApiService.post(
        endpoint: 'add-to-cart',
        isShow: false,
        body: body,
      );

      debugPrint("✅ Cart response: $response");

      final data = AddToCartModel.fromJson(response);
      addToCartModel.value = data;

      debugPrint("🛒 Cart items: ${addToCartModel.value.data?.length ?? 0}");

      if (response['status'] == true) {
        Get.to(() => MyCartScreen());
      }
    } catch (e) {
      debugPrint('❌ Error adding to cart: $e');
    } finally {
      if (index >= 0 && index < isAddToCartList.length) {
        isAddToCartList[index] = false;
      }
    }
  }
}*/




class ProductsController extends GetxController {
  RxInt selectedPetType = 0.obs;
  RxInt selectedCategory = 0.obs; // 0 = "All"

  int offset = 0;
  bool hasMoreProducts = true;
  bool _initialLoadDone = false;

  var isGetCategories = false.obs;
  var isGetSubCategories = false.obs;
  var isGetProductList = false.obs;    // first load only — shows full-screen spinner
  var isFilteringProducts = false.obs; // filter change — keeps grid, shows slim bar
  var isLoadingMore = false.obs;

  RxList<bool> isAddToCartList = <bool>[].obs;
  RxMap<int, bool> favoriteMap = <int, bool>{}.obs;

  Rx<GetCategoriesModel> getCategoriesModel = GetCategoriesModel().obs;
  Rx<GetSubCategoriesModel> getSubCategoriesModel = GetSubCategoriesModel().obs;
  Rx<GetProductListModel> getProductListModel = GetProductListModel().obs;
  Rx<AddToCartModel> addToCartModel = AddToCartModel().obs;

  /// Called every time ProductsScreen is entered (initState / didChangeDependencies).
  /// Resets all transient state so the screen behaves identically whether it is
  /// the first visit or a return from another screen.
  void resetState() {
    selectedPetType.value = 0;
    selectedCategory.value = 0;
    offset = 0;
    hasMoreProducts = true;
    _initialLoadDone = false; // ← key: forces full-screen spinner on re-entry

    isGetCategories.value = false;
    isGetSubCategories.value = false;
    isGetProductList.value = false;
    isFilteringProducts.value = false;
    isLoadingMore.value = false;

    getCategoriesModel.value = GetCategoriesModel();
    getSubCategoriesModel.value = GetSubCategoriesModel();
    getProductListModel.value = GetProductListModel(data: []);
    isAddToCartList.value = [];
    favoriteMap.clear();
  }

  void toggleFavorite(int productId) {
    favoriteMap[productId] = !(favoriteMap[productId] ?? false);
  }

  void _resetCartList(int count) {
    isAddToCartList.value =
    List<bool>.generate(count, (_) => false, growable: true);
  }

  void _extendCartList(int count) {
    for (int i = 0; i < count; i++) {
      isAddToCartList.add(false);
    }
  }

  // ─── Step 1: Categories ────────────────────────────────────────────────────
  Future<void> getCategories() async {
    try {
      isGetCategories.value = true;

      final response = await ApiService.post(
        endpoint: 'get-categories',
        isShow: false,
        body: {},
      );

      final data = GetCategoriesModel.fromJson(response);
      getCategoriesModel.value = data;

      if (data.data != null && data.data!.isNotEmpty) {
        selectedPetType.value = data.data![0].id ?? 0;
        await getSubCategories(selectedPetType.value);
      }
    } catch (e) {
      debugPrint('getCategories error: $e');
    } finally {
      isGetCategories.value = false;
    }
  }

  // ─── Step 2: Subcategories ────────────────────────────────────────────────
  Future<void> getSubCategories(int categoriesId) async {
    try {
      isGetSubCategories.value = true;
      offset = 0;
      hasMoreProducts = true;

      // FIX: always reset to "All" (0) when changing pet-type category
      // Without this, stale sub_category_id from a previous category is sent
      // to the API, returning wrong/empty results.
      selectedCategory.value = 0;

      // FIX: immediately clear the product list so the grid doesn't flash
      // stale data from the previous category while new data loads.
      getProductListModel.value = GetProductListModel(data: []);
      isAddToCartList.value = [];

      final response = await ApiService.post(
        endpoint: 'get-sub-categories/$categoriesId',
        isShow: false,
        body: {},
      );

      final data = GetSubCategoriesModel.fromJson(response);
      getSubCategoriesModel.value = data;

      // Pass 0 for subCategoryId = "All" (fetch all products in this category)
      await getProductList(categoriesId, 0, resetList: true);
    } catch (e) {
      debugPrint('getSubCategories error: $e');
      getSubCategoriesModel.value = GetSubCategoriesModel();
      getProductListModel.value = GetProductListModel(data: []);
      isAddToCartList.value = [];
    } finally {
      isGetSubCategories.value = false;
    }
  }

  // ─── Step 3: Products ─────────────────────────────────────────────────────
  Future<void> getProductList(
      int categoriesId,
      int subCategoryId, {
        bool resetList = false,
      }) async {
    try {
      if (resetList) {
        offset = 0;
        hasMoreProducts = true;

        if (!_initialLoadDone) {
          // Very first load — grid is empty, show centered spinner
          isGetProductList.value = true;
        } else {
          // Filter change — keep existing grid, show slim progress bar only
          isFilteringProducts.value = true;
        }
      } else {
        if (isLoadingMore.value || !hasMoreProducts) return;
        isLoadingMore.value = true;
      }

      final body = {
        "offset": offset,
        "category_id": categoriesId,
        "sub_category_id": subCategoryId,
      };

      debugPrint('getProductList body: $body');

      final response = await ApiService.post(
        endpoint: 'product-list',
        isShow: false,
        body: body,
      );

      final data = GetProductListModel.fromJson(response);
      final int count = ((response['count'] ?? 0) as num).toInt();
      final int total = ((response['total'] ?? 0) as num).toInt();
      final nextOffset = response['next_offset'];

      if (resetList) {
        getProductListModel.value = data;
        _resetCartList(data.data?.length ?? 0);
        _initialLoadDone = true;
      } else {
        if (data.data != null && data.data!.isNotEmpty) {
          final current = getProductListModel.value.data ?? [];
          getProductListModel.value = GetProductListModel(
            data: [...current, ...data.data!],
          );
          _extendCartList(data.data!.length);
        }
      }

      if (nextOffset == null || data.data == null || data.data!.isEmpty) {
        hasMoreProducts = false;
      } else {
        offset += count;
      }

      debugPrint('Loaded: ${getProductListModel.value.data?.length ?? 0} / $total');
    } catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('no products') || msg.contains('not found')) {
        debugPrint('Empty state: no products for this filter');
        hasMoreProducts = false;
        if (resetList) {
          getProductListModel.value = GetProductListModel(data: []);
          isAddToCartList.value = [];
        }
      } else {
        debugPrint('getProductList error: $e');
        if (resetList) {
          getProductListModel.value = GetProductListModel(data: []);
          isAddToCartList.value = [];
        }
      }
    } finally {
      if (resetList) {
        isGetProductList.value = false;
        isFilteringProducts.value = false;
      } else {
        isLoadingMore.value = false;
      }
    }
  }

  Future<void> loadMoreProducts() async {
    if (!hasMoreProducts || isLoadingMore.value) return;
    await getProductList(
      selectedPetType.value,
      selectedCategory.value,
      resetList: false,
    );
  }

  Future<void> refreshProducts() async {
    await getProductList(
      selectedPetType.value,
      selectedCategory.value,
      resetList: true,
    );
  }

  Future<void> addToCart(
      String id,
      String name,
      String finalPrice,
      String image,
      int index,
      ) async {
    if (index < 0 || index >= isAddToCartList.length) {
      debugPrint('addToCart: invalid index $index (size ${isAddToCartList.length})');
      return;
    }
    try {
      isAddToCartList[index] = true;

      final body = {
        "id": id,
        "name": name,
        "price": finalPrice,
        "qty": "1",
        "image": image,
      };

      final response = await ApiService.post(
        endpoint: 'add-to-cart',
        isShow: false,
        body: body,
      );

      addToCartModel.value = AddToCartModel.fromJson(response);

      if (response['status'] == true) {
        Get.to(() => MyCartScreen());
      }
    } catch (e) {
      debugPrint('addToCart error: $e');
    } finally {
      if (index >= 0 && index < isAddToCartList.length) {
        isAddToCartList[index] = false;
      }
    }
  }
}