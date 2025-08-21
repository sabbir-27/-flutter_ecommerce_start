import 'package:flutter/cupertino.dart';
import 'package:flutter_cart/flutter_cart.dart';
import '../../../core/data/data_provider.dart';
import '../../../models/product.dart';
import '../../../utility/snack_bar_helper.dart';
import 'package:e_commerce_flutter/utility/utility_extention.dart';

class ProductDetailProvider extends ChangeNotifier {
  final DataProvider _dataProvider;
  String? selectedVariant;
  final FlutterCart flutterCart = FlutterCart();

  ProductDetailProvider(this._dataProvider);

  void addToCart(Product product) {
    // Check if variant selection is required
    if ((product.proVariantId?.isNotEmpty ?? false) && selectedVariant == null) {
      SnackBarHelper.showErrorSnackBar('Please select a variant');
      return;
    }

    // Determine price safely
    double price = (product.offerPrice != null && product.offerPrice != product.price)
        ? product.offerPrice!
        : product.price ?? 0.0;

    // Add product to cart
    flutterCart.addToCart(
      cartModel: CartModel(
        productId: product.sId ?? '',
        productName: product.name ?? '',
        productImages: [
          product.images.safeElementAt(0)?.url ?? ''
        ],
        variants: [
          ProductVariant(
            price: price,
            color: selectedVariant,
          )
        ],
        productDetails: product.description ?? '',
      ),
    );

    // Reset selected variant
    selectedVariant = null;

    SnackBarHelper.showSuccessSnackBar('Item Added');
    notifyListeners();
  }

  void updateUI() {
    notifyListeners();
  }
}
