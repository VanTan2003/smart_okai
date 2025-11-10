
class TPricingCalculator {
  static double calculateTotalPrice(double productPrice, String location) {
    double shippingCost = getShippingCost(location);

    double totalPrice = productPrice + shippingCost;
    return totalPrice;
  }

  static double calculateShippingCost(double productPrice, String location) {
    return getShippingCost(location);
  }


  static double calculateTax(double productPrice, String location) {
    return 0.0;
  }

  static double getTaxRateForLocation(String location) {
    return 0.0;
  }

  static double getShippingCost(String location) {
    if (location == 'VN') {
      return 50000.0;
    }
    return 50000.0;
  }
}