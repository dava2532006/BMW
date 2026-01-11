/// Delivery platform configuration for BMW FOOD AND DRINK
class DeliveryPlatform {
  final String name;
  final String deepLink;
  final String webUrl;
  final String logoAsset;

  const DeliveryPlatform({
    required this.name,
    required this.deepLink,
    required this.webUrl,
    required this.logoAsset,
  });
}

/// Delivery platforms data
class DeliveryPlatforms {
  DeliveryPlatforms._();

  /// GoFood platform configuration
  static const DeliveryPlatform goFood = DeliveryPlatform(
    name: 'GoFood',
    deepLink: 'gojek://food/merchant/bmw-food-and-drink',
    webUrl: 'https://gofood.co.id/bmw-food-and-drink',
    logoAsset: 'assets/images/gofood_logo.png',
  );

  /// GrabFood platform configuration
  static const DeliveryPlatform grabFood = DeliveryPlatform(
    name: 'GrabFood',
    deepLink: 'grab://open?screenType=FOOD&merchantId=bmw-food-and-drink',
    webUrl: 'https://food.grab.com/id/en/restaurant/bmw-food-and-drink',
    logoAsset: 'assets/images/grabfood_logo.png',
  );

  /// ShopeeFood platform configuration
  static const DeliveryPlatform shopeeFood = DeliveryPlatform(
    name: 'ShopeeFood',
    deepLink: 'shopeefood://restaurant/bmw-food-and-drink',
    webUrl: 'https://shopee.co.id/food/bmw-food-and-drink',
    logoAsset: 'assets/images/shopeefood_logo.png',
  );

  /// List of all available delivery platforms
  static const List<DeliveryPlatform> all = [
    goFood,
    grabFood,
    shopeeFood,
  ];

  /// Get platform by name
  static DeliveryPlatform? getByName(String name) {
    try {
      return all.firstWhere(
        (platform) => platform.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }
}
