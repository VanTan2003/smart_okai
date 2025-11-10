import 'package:get/get.dart';
import 'package:project_okai/features/shop/models/product_model.dart';
import '../../../data/repositories/products/product_repository.dart';
import '../../../utils/popups/loader.dart';

class ProductController extends GetxController {
  static ProductController get instance => Get.find();

  final productRepository = Get.put(ProductRepository());
  final RxList<ProductModel> featuredProducts = <ProductModel>[].obs;
  final RxList<ProductModel> allProducts = <ProductModel>[].obs;
  final RxList<ProductModel> popularProducts = <ProductModel>[].obs;
  final RxList<ProductModel> newestProducts = <ProductModel>[].obs;
  RxList<ProductModel> searchResults = <ProductModel>[].obs;
  final isLoading = true.obs;
  final carousalCurrentIndex = 0.obs;

  @override
  void onInit() {
    fetchFeaturedProducts();
    fetchAllProducts();
    fetchPopularProducts();
    fetchNewestProducts();
    super.onInit();
  }

  void updatePageIndicator(index) {
    carousalCurrentIndex.value = index;
  }
  double getFinalPrice(ProductModel p) {
    return p.sale > 0 ? (p.price * (1 - p.sale / 100)).toDouble() : p.price.toDouble();
  }

  Future<void> fetchFeaturedProducts() async {
    try {
      isLoading.value = true;
      final products = await productRepository.getFeaturedProducts();
      featuredProducts.assignAll(products);
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> fetchPopularProducts() async {
    try {
      isLoading.value = true;
      final products = await productRepository.getPopularProducts();
      popularProducts.assignAll(products);
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchNewestProducts() async {
    try {
      isLoading.value = true;
      final products = await productRepository.getNewestProducts();
      newestProducts.assignAll(products);
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAllProducts() async {
    try {
      isLoading.value = true;
      final products = await productRepository.getAllProducts();
      allProducts.assignAll(products);
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Notification11'.tr, message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      searchResults.value = [];
      return;
    }

    final lowerCaseQuery = query.toLowerCase();

    final results = allProducts.where((product) {
      return product.getLocalizedName().toLowerCase().contains(lowerCaseQuery);
    }).toList();

    searchResults.value = results;
  }

  final selectedSortOption = 'Name'.obs;

  final selectedAllProductsSortOption = 'Name'.obs;

  void applySortOption(String sortOption) {
    selectedSortOption.value = sortOption;
    sortSearchResults(sortOption);
  }

  void applyAllProductsSort(String sortOption) {
    selectedAllProductsSortOption.value = sortOption;
    sortProducts(sortOption);
  }

  void sortProducts(String sortOption) {
    switch (sortOption) {
      case 'Name':
        allProducts.sort((a, b) => a.getLocalizedName().compareTo(b.getLocalizedName()));
        break;

      case 'HigherPrice':
        allProducts.sort((a, b) => getFinalPrice(b).compareTo(getFinalPrice(a)));
        break;

      case 'LowerPrice':
        allProducts.sort((a, b) => getFinalPrice(a).compareTo(getFinalPrice(b)));
        break;

      case 'Sale':
        allProducts.sort((a, b) => b.sale.compareTo(a.sale));
        break;

      case 'Newest':
        allProducts.sort((a, b) => b.date!.compareTo(a.date!));
        break;

      case 'Popularity':
        allProducts.sort((a, b) => b.ratingSummary.totalCount.compareTo(a.ratingSummary.totalCount));
        break;

      default:
        allProducts.sort((a, b) => a.getLocalizedName().compareTo(b.getLocalizedName()));
    }
    allProducts.refresh();
  }

  void sortSearchResults(String sortOption) {
    switch (sortOption) {
      case 'Name':
        searchResults.sort((a, b) => a.getLocalizedName().compareTo(b.getLocalizedName()));
        break;

      case 'HigherPrice':
        searchResults.sort((a, b) => getFinalPrice(b).compareTo(getFinalPrice(a)));
        break;

      case 'LowerPrice':
        searchResults.sort((a, b) => getFinalPrice(a).compareTo(getFinalPrice(b)));
        break;

      case 'Sale':
        searchResults.sort((a, b) => b.sale.compareTo(a.sale));
        break;

      case 'Newest':
        searchResults.sort((a, b) => b.date!.compareTo(a.date!));
        break;

      case 'Popularity':
        searchResults.sort((a, b) => b.ratingSummary.totalCount.compareTo(a.ratingSummary.totalCount));
        break;

      default:
        searchResults.sort((a, b) => a.getLocalizedName().compareTo(b.getLocalizedName()));
    }
    searchResults.refresh();
  }
}