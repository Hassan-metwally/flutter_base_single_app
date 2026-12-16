import '../../../../core/core.dart';
import '../../domain/usecases/update_cart_delivery_fees_usecase.dart';
import '../../domain/usecases/upsert_cart_item_usecase.dart';
import '../models/api_cart_item_model.dart';
import '../models/api_cart_model.dart';
import 'cart_datasource.dart';

// @Injectable(as: CartDatasource)
class CartMockDatasource extends CartDatasource {
  static const _mockDelay = Duration(milliseconds: 400);

  ApiCartModel get _mockCart => ApiCartModel(
        id: 1,
        items: [
          ApiCartItemModel(
            productId: 1,
            productName: 'Fresh Tomatoes',
            productImage: AttachmentEntity.fromNetwork(
              url: 'https://images.unsplash.com/photo-1546094096-0df4bcaaa337?auto=format&fit=crop&w=400&h=400&q=80',
            ),
            cartQuantity: 2,
            availableQuantity: 50,
            price: '24.00',
          ),
          ApiCartItemModel(
            productId: 2,
            productName: 'Organic Bananas',
            productImage: AttachmentEntity.fromNetwork(
              url: 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?auto=format&fit=crop&w=400&h=400&q=80',
            ),
            cartQuantity: 1,
            availableQuantity: 30,
            price: '12.50',
          ),
          ApiCartItemModel(
            productId: 3,
            productName: 'Whole Milk',
            productImage: AttachmentEntity.fromNetwork(
              url: 'https://images.unsplash.com/photo-1563636619-e9143da7973b?auto=format&fit=crop&w=400&h=400&q=80',
            ),
            cartQuantity: 3,
            availableQuantity: 20,
            price: '18.00',
          ),
        ],
        productsPrice: '54.50',
        deliveryPrice: '10.00',
        totalPrice: '69.50',
        taxAmount: '5.00',
      );

  @override
  Future<ApiCartModel> getCartItems(NoParams params) async {
    await Future<void>.delayed(_mockDelay);
    return _mockCart;
  }

  @override
  Future<ApiCartModel> upsertCartItem(AddToCartParams params) async {
    await Future<void>.delayed(_mockDelay);
    return _mockCart;
  }

  @override
  Future<ApiCartModel> deleteItemFromCart(int itemId) async {
    await Future<void>.delayed(_mockDelay);
    final remainingItems = _mockCart.items?.where((item) => item.productId != itemId).toList() ?? [];
    return ApiCartModel(
      id: _mockCart.id,
      items: remainingItems,
      productsPrice: _mockCart.productsPrice,
      deliveryPrice: _mockCart.deliveryPrice,
      totalPrice: _mockCart.totalPrice,
      taxAmount: _mockCart.taxAmount,
    );
  }

  @override
  Future<ApiCartModel> updateCartDeliveryFees(UpdateCartDeliveryFeesParams params) async {
    await Future<void>.delayed(_mockDelay);
    return _mockCart;
  }

  @override
  Future<String> checkoutCart(NoParams params) async {
    await Future<void>.delayed(_mockDelay);
    return 'Order placed successfully';
  }
}
