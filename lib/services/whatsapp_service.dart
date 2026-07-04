import 'package:url_launcher/url_launcher.dart';
import '../models/app_models.dart';

class WhatsAppService {
  static const String _restaurantNumber = "923008881223";

  static Future<void> placeOrder({
    required String name,
    required String phone,
    required String address,
    required String notes,
    required List<CartItem> items,
    required double subtotal,
    required double deliveryFee,
    required double grandTotal,
    double? lat,
    double? lng,
  }) async {
    final buffer = StringBuffer();
    buffer.writeln("*🛎️ NEW ORDER - THE SECOND WIFE*");
    buffer.writeln("-------------------------");
    buffer.writeln("*Customer:* $name");
    buffer.writeln("*Phone:* $phone");
    buffer.writeln("*Address:* $address");
    if (lat != null && lng != null) {
      buffer.writeln("*GPS:* https://maps.google.com/?q=$lat,$lng");
    }
    buffer.writeln("-------------------------");
    buffer.writeln("*ORDER DETAILS:*");
    for (var item in items) {
      buffer.writeln(
          "${item.quantity}x ${item.product.name} - \$${(item.product.price * item.quantity).toStringAsFixed(2)}");
    }
    buffer.writeln("-------------------------");
    buffer.writeln("*Subtotal:* \$${subtotal.toStringAsFixed(2)}");
    buffer.writeln("*Delivery Fee:* \$${deliveryFee.toStringAsFixed(2)}");
    buffer.writeln("*GRAND TOTAL:* \$${grandTotal.toStringAsFixed(2)}");
    if (notes.isNotEmpty) {
      buffer.writeln("-------------------------");
      buffer.writeln("*Notes:* $notes");
    }

    final encodedMsg = Uri.encodeComponent(buffer.toString());
    final url = Uri.parse("https://wa.me/$_restaurantNumber?text=$encodedMsg");

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
