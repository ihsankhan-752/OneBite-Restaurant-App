import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:onebite/controllers/image_controller.dart';
import 'package:onebite/controllers/restaurant_menu_controller.dart';
import 'package:onebite/screens/custom_navbar/add_menu/widgets/category_chip_widget.dart';
import 'package:onebite/screens/custom_navbar/add_menu/widgets/image_picker_widget.dart';
import 'package:onebite/screens/custom_navbar/add_menu/widgets/section_card_widget.dart';
import 'package:onebite/screens/custom_navbar/add_menu/widgets/show_image_source_sheet.dart';
import 'package:onebite/screens/custom_navbar/custom_navbar_screen.dart';
import 'package:onebite/utils/custom_msg.dart';
import 'package:onebite/widgets/buttons.dart';
import 'package:provider/provider.dart';

import '../../../widgets/text_inputs.dart';

class AddMenuScreen extends StatefulWidget {
  const AddMenuScreen({super.key});

  @override
  State<AddMenuScreen> createState() => _AddMenuScreenState();
}

class _AddMenuScreenState extends State<AddMenuScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _categoryController = TextEditingController();

  bool _isAvailable = true;

  final List<String> _presetCategories = [
    'Starters',
    'Main Course',
    'Desserts',
    'Beverages',
    'Sides',
    'Specials',
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final imageController = Provider.of<ImageController>(context);
    const primary = Color(0xFFE8522A);
    const surfaceDark = Color(0xFF1C1C1E);
    const cardColor = Color(0xFF2C2C2E);
    const borderColor = Color(0xFF3A3A3C);

    return Scaffold(
      backgroundColor: surfaceDark,
      appBar: AppBar(
        backgroundColor: surfaceDark,
        elevation: 0,
        surfaceTintColor: Colors.transparent,

        title: const Text(
          'Add Menu Item',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
            children: [
              Consumer<ImageController>(
                builder: (context, imageController, child) {
                  return ImagePickerWidget(
                    pickedImage: imageController.selectedImage,
                    onTap: () => showImageSourceSheet(
                      context,
                      () {
                        Navigator.pop(context);
                        imageController.pickImage(ImageSource.camera);
                      },
                      () {
                        Navigator.pop(context);
                        imageController.pickImage(ImageSource.gallery);
                      },
                    ),
                    primary: primary,
                    cardColor: cardColor,
                    borderColor: borderColor,
                  );
                },
              ),
              const SizedBox(height: 24),

              SectionCardWidget(
                cardColor: cardColor,
                borderColor: borderColor,
                title: 'Basic Info',
                icon: Icons.restaurant_menu_rounded,
                primary: primary,
                children: [
                  MenuTextField(
                    controller: _nameController,
                    label: 'Item Name',
                    hint: 'e.g. Grilled Chicken Burger',
                    icon: Icons.label_outline_rounded,
                    textCapitalization: TextCapitalization.words,
                  ),
                  const SizedBox(height: 16),
                  MenuTextField(
                    controller: _descriptionController,
                    label: 'Description',
                    hint: 'Describe the item (optional)',
                    icon: Icons.notes_rounded,
                    maxLines: 3,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              SectionCardWidget(
                cardColor: cardColor,
                borderColor: borderColor,
                title: 'Pricing',
                icon: Icons.payments_outlined,
                primary: primary,
                children: [
                  MenuTextField(
                    controller: _priceController,
                    label: 'Price',
                    hint: '0.00',
                    icon: Icons.attach_money_rounded,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    prefix: const Text(
                      'PKR ',
                      style: TextStyle(
                        color: Color(0xFF8E8E93),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              SectionCardWidget(
                cardColor: cardColor,
                borderColor: borderColor,
                title: 'Category',
                icon: Icons.category_outlined,
                primary: primary,
                children: [
                  MenuTextField(
                    controller: _categoryController,
                    label: 'Category',
                    hint: 'e.g. Main Course',
                    icon: Icons.tag_rounded,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _presetCategories.map((cat) {
                      return CategoryChipWidget(
                        label: cat,
                        primary: primary,
                        isSelected:
                            _categoryController.text.trim().toLowerCase() ==
                            cat.toLowerCase(),
                        onTap: () =>
                            setState(() => _categoryController.text = cat),
                      );
                    }).toList(),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Container(
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: borderColor),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color:
                            (_isAvailable ? primary : const Color(0xFF636366))
                                .withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        _isAvailable
                            ? Icons.storefront_outlined
                            : Icons.store_outlined,
                        color: _isAvailable ? primary : const Color(0xFF636366),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Available for Order',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _isAvailable
                                ? 'Customers can order this item'
                                : 'Item is hidden from customers',
                            style: const TextStyle(
                              color: Color(0xFF8E8E93),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch.adaptive(
                      value: _isAvailable,
                      activeThumbColor: primary,
                      onChanged: (val) => setState(() => _isAvailable = val),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(
          20,
          16,
          20,
          MediaQuery.of(context).padding.bottom + 16,
        ),
        decoration: BoxDecoration(
          color: surfaceDark,
          border: Border(
            top: BorderSide(color: borderColor.withValues(alpha: 0.5)),
          ),
        ),
        child: Consumer<RestaurantMenuController>(
          builder: (context, controller, child) {
            return PrimaryButton(
              text: controller.isLoading ? "Please Wait...." : "Add to Menu",
              onPressed: () async {
                await controller.addMenu(
                  image: imageController.selectedImage,
                  name: _nameController.text,
                  price: _priceController.text,
                  description: _descriptionController.text,
                  category: _categoryController.text,
                );
                if (!context.mounted) return;
                if (controller.errorMsg != null &&
                    controller.errorMsg!.isNotEmpty) {
                  showCustomMsg(context, controller.errorMsg!);

                  return;
                }

                imageController.removeImage();

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => CustomNavbarScreen()),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
