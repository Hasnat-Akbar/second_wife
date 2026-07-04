import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import '../../../providers/app_providers.dart';
import '../../../services/location_service.dart';
import '../../../services/whatsapp_service.dart';
import '../../../widgets/glass_container.dart';
import '../../../core/constants/app_colors.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  Position? _currentPosition;
  bool _isLoadingLocation = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _fetchLocation() async {
    setState(() => _isLoadingLocation = true);
    final position = await LocationService.getCurrentLocation();

    if (mounted) {
      setState(() {
        _currentPosition = position;
        _isLoadingLocation = false;
      });

      if (position == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Failed to get location. Please enable GPS.'),
              backgroundColor: AppColors.error),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('GPS Location captured securely.'),
              backgroundColor: AppColors.primaryContainer),
        );
      }
    }
  }

  void _submitOrder() {
    if (_formKey.currentState!.validate()) {
      final cart = context.read<CartProvider>();
      WhatsAppService.placeOrder(
        name: _nameCtrl.text,
        phone: _phoneCtrl.text,
        address: _addressCtrl.text,
        notes: _notesCtrl.text,
        items: cart.items,
        subtotal: cart.subtotal,
        deliveryFee: cart.deliveryFee,
        grandTotal: cart.grandTotal,
        lat: _currentPosition?.latitude,
        lng: _currentPosition?.longitude,
      ).then((_) {
        // Optional: clear cart and redirect to success page after launching WA
        // cart.clearCart();
        // context.go('/');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final isDesktop = MediaQuery.of(context).size.width > 800;

    // Security block: If cart is empty, user shouldn't be on checkout
    if (cart.items.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => context.go('/cart'));
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: Text('Secure Checkout',
            style: Theme.of(context).textTheme.titleLarge),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Form(
              key: _formKey,
              child: Flex(
                direction: isDesktop ? Axis.horizontal : Axis.vertical,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Form Column
                  Expanded(
                    flex: isDesktop ? 2 : 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Delivery Details',
                            style: Theme.of(context).textTheme.displaySmall),
                        const SizedBox(height: 32),
                        GlassContainer(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('1. Contact Information',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(color: AppColors.primary)),
                              const SizedBox(height: 24),
                              TextFormField(
                                controller: _nameCtrl,
                                decoration: const InputDecoration(
                                    labelText: 'Full Name',
                                    prefixIcon: Icon(Icons.person)),
                                validator: (v) => v!.isEmpty
                                    ? 'Please enter your name'
                                    : null,
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: _phoneCtrl,
                                decoration: const InputDecoration(
                                    labelText: 'Phone Number',
                                    prefixIcon: Icon(Icons.phone)),
                                keyboardType: TextInputType.phone,
                                validator: (v) => v!.isEmpty
                                    ? 'Please enter your phone number'
                                    : null,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        GlassContainer(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('2. Address Details',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(color: AppColors.primary)),
                                  TextButton.icon(
                                    icon: _isLoadingLocation
                                        ? const SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: AppColors.primary))
                                        : const Icon(Icons.my_location,
                                            color: AppColors.primary),
                                    label: Text('Use GPS',
                                        style: TextStyle(
                                            color: AppColors.primary)),
                                    onPressed: _isLoadingLocation
                                        ? null
                                        : _fetchLocation,
                                  )
                                ],
                              ),
                              const SizedBox(height: 24),
                              if (_currentPosition != null)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                        color:
                                            AppColors.primary.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                            color: AppColors.primary
                                                .withOpacity(0.3))),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.check_circle,
                                            color: AppColors.primary),
                                        const SizedBox(width: 12),
                                        Text('GPS Coordinates Attached',
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelSmall
                                                ?.copyWith(
                                                    color: AppColors.primary)),
                                      ],
                                    ),
                                  ),
                                ),
                              TextFormField(
                                controller: _addressCtrl,
                                decoration: const InputDecoration(
                                    labelText: 'Street Address & Apartment',
                                    prefixIcon: Icon(Icons.home)),
                                maxLines: 2,
                                validator: (v) => v!.isEmpty
                                    ? 'Please enter your delivery address'
                                    : null,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        GlassContainer(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('3. Optional Notes',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(color: AppColors.primary)),
                              const SizedBox(height: 24),
                              TextFormField(
                                controller: _notesCtrl,
                                decoration: const InputDecoration(
                                    labelText:
                                        'Allergies, delivery instructions, etc.',
                                    prefixIcon: Icon(Icons.note)),
                                maxLines: 3,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isDesktop)
                    const SizedBox(width: 40)
                  else
                    const SizedBox(height: 40),

                  // Order Summary Column
                  Expanded(
                    flex: isDesktop ? 1 : 0,
                    child: GlassContainer(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Final Order',
                              style: Theme.of(context).textTheme.headlineLarge),
                          const SizedBox(height: 24),
                          ...cart.items.map((item) => Padding(
                                padding: const EdgeInsets.only(bottom: 12.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                        child: Text(
                                            '${item.quantity}x ${item.product.name}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium)),
                                    Text(
                                        '\$${(item.product.price * item.quantity).toStringAsFixed(2)}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium),
                                  ],
                                ),
                              )),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Divider(color: AppColors.outlineVariant),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Total',
                                  style:
                                      Theme.of(context).textTheme.titleLarge),
                              Text('\$${cart.grandTotal.toStringAsFixed(2)}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(color: AppColors.primary)),
                            ],
                          ),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              icon: const Icon(Icons.send),
                              label: const Text('Place Order (WhatsApp)'),
                              style: ElevatedButton.styleFrom(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 20)),
                              onPressed: _submitOrder,
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
