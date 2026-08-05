import 'package:get/get.dart';

import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductController extends GetxController {

  final ApiService apiService = ApiService();

  RxList<ProductModel> products = <ProductModel>[].obs;
  RxList<ProductModel> displayProducts = <ProductModel>[].obs;

  RxBool isLoading = false.obs;
  RxBool hasError = false.obs;
  String errorMessage = "";


  RxString searchQuery = "".obs;

  @override
  void onInit() {
    fetchProducts();


    debounce(
      searchQuery,
          (String query) {
        _performSearch(query);
      },
      time: const Duration(milliseconds: 300),
    );

    super.onInit();
  }

  void fetchProducts() async {
    try {
      isLoading.value = true;
      hasError.value = false;

      final result = await apiService.getProducts();

      products.assignAll(result);
      displayProducts.assignAll(result);
    } catch (e) {
      hasError.value = true;
      errorMessage = "Something went wrong";
    } finally {
      isLoading.value = false;
    }
  }

  void filterByCategory(String category) {
    if (category == "All") {
      displayProducts.assignAll(products);
      return;
    }

    displayProducts.assignAll(
        products.where(
                (product) => product.category.toLowerCase().contains(category.toLowerCase())
        ).toList()
    );
  }


  void searchProduct(String value) {
    searchQuery.value = value;
  }


  void _performSearch(String value) {
    if (value.isEmpty) {
      displayProducts.assignAll(products);
    } else {
      displayProducts.assignAll(
          products.where(
                  (product) => product.title.toLowerCase().contains(value.toLowerCase())
          ).toList()
      );
    }
  }
}
