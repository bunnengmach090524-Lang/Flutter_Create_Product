// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';


// // void main() => runApp(const MyApp());

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       theme: ThemeData(colorSchemeSeed: const Color(0xFF36618E)),
// //       home: const CreateProductPage(),
// //     );
// //   }
// // }

// // class CreateProductPage extends StatefulWidget {
// //   const CreateProductPage({super.key});

// //   @override
// //   State<CreateProductPage> createState() => _CreateProductPageState();
// // }

// // class _CreateProductPageState extends State<CreateProductPage> {
// //   final _fromKey = GlobalKey<FormState>();
// //   final _codeController = TextEditingController();
// //   final _nameController = TextEditingController();
// //   final _priceController = TextEditingController();
// //   String? _category;


// //   final List<String> _categories = [
// //     'Computer Accessories',
// //     'Laptop',
// //     'Mobile Phone',
// //     'Home Appliance',
// //   ];

// //   @override
// //   void dispose() {
// //     // TODO: implement activate
// //     _codeController.dispose();
// //     _nameController.dispose();
// //     _priceController.dispose();

// //     super.dispose();
// //   }

// //   String? _validatePrice(String? value) {
// //     if (value == null || value.trim().isEmpty) return 'Price is required';
// //     final price = double.tryParse(value.trim());
// //     if (price == null)  return 'Price must be a number';
// //     if (price < 0 ) return 'Price must be >= 0 ';

// //     return null;
// //   }

// //   Future<void> _save() async {
// //     if (!_fromKey.currentState!.validate()) return;

// //     final confirmed = await showDialog<bool>(
// //       context: context, 
// //       builder: (dialogContext) => AlertDialog(
// //         title: const Text('Saving Product'),
// //         content: const Text('Do you want to save this products?'),
// //         actions: [
// //           TextButton(
// //             onPressed: () => Navigator.pop(dialogContext, false), 
// //             child: const Text('Cancel'),
// //           ),

// //           ElevatedButton(
// //             onPressed: () => Navigator.pop(dialogContext, true), 
// //             child: const Text('Save'),
// //           ),
// //         ],
// //       ),
// //     );
// //     if (confirmed != true || !mounted) return;

// //     // put your database or API save here 

// //     ScaffoldMessenger.of(context).showSnackBar(
// //       const SnackBar(
// //         content: Text('Successfully Saved'),
// //         backgroundColor: Colors.green,
// //       ),
// //     );
// //   }

// //   InputDecoration _decoration(String label) {
// //     return InputDecoration(
// //       labelText: label,
// //       border: const OutlineInputBorder(),
// //     );
// //   }
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text('Create Product')),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(20),
// //         child: Form(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.stretch,
// //             children: [
// //               TextFormField(
// //                 controller: _codeController,
// //                 decoration: _decoration('Product Code'),
// //                 validator: (v) => v == null || v.trim().isEmpty ? 
// //                             'Code is required' : null,
// //               ),
// //               const SizedBox(height: 20),
// //               TextFormField(
// //                 controller: _nameController,
// //                 decoration: _decoration('Product Name'),
// //                 validator: (v) => v == null || v.trim().isEmpty? 
// //                             'Name is required' : null,
// //               ),
// //               const SizedBox(height: 20),
// //               TextFormField(
// //                 controller: _priceController,
// //                 decoration: _decoration('Product Price').copyWith(suffixText: '\$'),
// //                 inputFormatters: [
// //                   FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
// //                 ],
// //                 keyboardType: const TextInputType.numberWithOptions(
// //                   decimal: true, 
// //                   signed: true,
// //                 ),
// //                 validator: _validatePrice,
// //               ),
// //               const SizedBox(height: 20),
// //               DropdownButtonFormField<String> (
// //                 initialValue: _category , 
// //                 isExpanded: true,
// //                 decoration: _decoration('Products Category'),
// //                 items: _categories.map((c) => DropdownMenuItem(
// //                   value: c,
// //                   child: Text(c))).toList(),  
// //                 onChanged: (v) => setState(() => _category = v),
// //                 validator: (v) => v == null ? 'Category is required ': null,
// //               ),
// //               const SizedBox(height: 25),
// //               ElevatedButton(
// //                 onPressed: _save,
// //                 child: const Text('Save'),
// //               )
// //             ],
// //           )
// //         ),
// //       ),
// //     );
// //   }
// // }



// // here 
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// void main() => runApp(const MyApp());

// class Product {
//   final String code;
//   final String name;
//   final double price;
//   final String category;

//   Product({
//     required this.code,
//     required this.name,
//     required this.price,
//     required this.category,
//   });
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(colorSchemeSeed: const Color(0xFF36618E)),
//       home: const CreateProductPage(),
//     );
//   }
// }

// class CreateProductPage extends StatefulWidget {
//   const CreateProductPage({super.key});

//   @override
//   State<CreateProductPage> createState() => _CreateProductPageState();
// }

// class _CreateProductPageState extends State<CreateProductPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _codeController = TextEditingController();
//   final _nameController = TextEditingController();
//   final _priceController = TextEditingController();
//   String? _category;

//   // ទិន្នន័យសម្រាប់តារាង
//   final List<Product> _products = [];

//   final List<String> _categories = [
//     'Computer Accessories',
//     'Laptop',
//     'Mobile Phone',
//     'Home Appliance',
//   ];

//   @override
//   void dispose() {
//     _codeController.dispose();
//     _nameController.dispose();
//     _priceController.dispose();
//     super.dispose();
//   }

//   String? _validatePrice(String? value) {
//     if (value == null || value.trim().isEmpty) return 'Price is required';
//     final price = double.tryParse(value.trim());
//     if (price == null) return 'Price must be a number';
//     if (price < 0) return 'Price must be >= 0';
//     return null;
//   }

//   Future<void> _save() async {
//     if (!_formKey.currentState!.validate()) return;

//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (dialogContext) => AlertDialog(
//         title: const Text('Saving Product'),
//         content: const Text('Do you want to save this product?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(dialogContext, false),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () => Navigator.pop(dialogContext, true),
//             child: const Text('Save'),
//           ),
//         ],
//       ),
//     );
//     if (confirmed != true || !mounted) return;

//     // បន្ថែមផលិតផលចូលក្នុង List
//     setState(() {
//       _products.add(Product(
//         code: _codeController.text.trim(),
//         name: _nameController.text.trim(),
//         price: double.parse(_priceController.text.trim()),
//         category: _category!,
//       ));
//       _category = null;
//     });

//     // សម្អាត form
//     _formKey.currentState!.reset();
//     _codeController.clear();
//     _nameController.clear();
//     _priceController.clear();

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Successfully Saved'),
//         backgroundColor: Colors.green,
//       ),
//     );
//   }

//   InputDecoration _decoration(String label) {
//     return InputDecoration(
//       labelText: label,
//       border: const OutlineInputBorder(),
//     );
//   }

//   Widget _buildTable() {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: DataTable(
//         columns: const [
//           DataColumn(label: Text('Code')),
//           DataColumn(label: Text('Name')),
//           DataColumn(label: Text('Price')),
//           DataColumn(label: Text('Category')),
//         ],
//         rows: _products
//             .map((p) => DataRow(cells: [
//                   DataCell(Text(p.code)),
//                   DataCell(Text(p.name)),
//                   DataCell(Text('\$${p.price.toStringAsFixed(2)}')),
//                   DataCell(Text(p.category)),
//                 ]))
//             .toList(),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Create Product')),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               TextFormField(
//                 controller: _codeController,
//                 decoration: _decoration('Product Code'),
//                 validator: (v) =>
//                     v == null || v.trim().isEmpty ? 'Code is required' : null,
//               ),
//               const SizedBox(height: 20),
//               TextFormField(
//                 controller: _nameController,
//                 decoration: _decoration('Product Name'),
//                 validator: (v) =>
//                     v == null || v.trim().isEmpty ? 'Name is required' : null,
//               ),
//               const SizedBox(height: 20),
//               TextFormField(
//                 controller: _priceController,
//                 decoration:
//                     _decoration('Product Price').copyWith(suffixText: '\$'),
//                 inputFormatters: [
//                   FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
//                 ],
//                 keyboardType:
//                     const TextInputType.numberWithOptions(decimal: true),
//                 validator: _validatePrice,
//               ),
//               const SizedBox(height: 20),
//               DropdownButtonFormField<String>(
//                 initialValue: _category,
//                 isExpanded: true,
//                 decoration: _decoration('Products Category'),
//                 items: _categories
//                     .map((c) => DropdownMenuItem(value: c, child: Text(c)))
//                     .toList(),
//                 onChanged: (v) => setState(() => _category = v),
//                 validator: (v) => v == null ? 'Category is required' : null,
//               ),
//               const SizedBox(height: 25),
//               ElevatedButton(
//                 onPressed: _save,
//                 child: const Text('Save'),
//               ),
//               const SizedBox(height: 25),
//               _buildTable(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


// here Phoeuk 
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ======================================
// MAIN APP
// ======================================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Product Management',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ProductPage(title: 'Create Product'),
    );
  }
}

// ======================================
// PRODUCT PAGE
// ======================================

class ProductPage extends StatefulWidget {
  const ProductPage({super.key, required this.title});

  final String title;

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final _formKey = GlobalKey<FormState>();

  final codeController = TextEditingController();
  final nameController = TextEditingController();
  final priceController = TextEditingController();

  Category? selectedCategory;

  final List<Product> products = [];

  // ====================================
  // SUBMIT FORM
  // ====================================

  void saveProduct() {
    if (_formKey.currentState!.validate()) {
      final product = Product(
        code: codeController.text.trim(),
        name: nameController.text.trim(),
        price: double.parse(priceController.text),
        category: selectedCategory,
      );

      setState(() {
        products.add(product);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product created successfully!')),
      );

      clearForm();
    }
  }

  // ====================================
  // CLEAR FORM
  // ====================================

  void clearForm() {
    _formKey.currentState!.reset();

    codeController.clear();
    nameController.clear();
    priceController.clear();

    setState(() {
      selectedCategory = null;
    });
  }

  // ====================================
  // DISPOSE
  // ====================================

  @override
  void dispose() {
    codeController.dispose();
    nameController.dispose();
    priceController.dispose();
    super.dispose();
  }

  // ====================================
  // BUILD UI
  // ====================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // FORM
            Form(
              key: _formKey,

              child: Column(
                children: [
                  // CODE
                  TextFormField(
                    controller: codeController,
                    decoration: const InputDecoration(
                      labelText: 'Code',
                      prefixIcon: Icon(Icons.qr_code),
                      border: OutlineInputBorder(),
                    ),

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a code';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // NAME
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      prefixIcon: Icon(Icons.inventory),
                      border: OutlineInputBorder(),
                    ),

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a name';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // PRICE
                  TextFormField(
                    controller: priceController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),

                    decoration: const InputDecoration(
                      labelText: 'Price',
                      prefixIcon: Icon(Icons.attach_money),
                      border: OutlineInputBorder(),
                    ),

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a price';
                      }

                      final price = double.tryParse(value.trim());

                      if (price == null || price <= 0) {
                        return 'Please enter a valid price';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // CATEGORY
                  DropdownButtonFormField<Category>(
                    value: selectedCategory,

                    isExpanded: true,

                    decoration: const InputDecoration(
                      labelText: 'Category',
                      prefixIcon: Icon(Icons.category),
                      border: OutlineInputBorder(),
                    ),

                    hint: const Text('Select a category'),

                    items: categories.map((category) {
                      return DropdownMenuItem<Category>(
                        value: category,
                        child: Text('${category.code} - ${category.text}'),
                      );
                    }).toList(),

                    onChanged: (Category? newValue) {
                      setState(() {
                        selectedCategory = newValue;
                      });
                    },

                    validator: (Category? value) {
                      if (value == null) {
                        return 'Please select a category';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 24),

                  // BUTTONS
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: saveProduct,
                          icon: const Icon(Icons.save),
                          label: const Text('Save Product'),
                        ),
                      ),

                      const SizedBox(width: 10),

                      OutlinedButton(
                        onPressed: clearForm,
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // PRODUCT LIST
            const Text(
              'Product List',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            if (products.isEmpty)
              const Center(child: Text('No products available')),

            ...products.map((product) {
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.inventory_2),

                  title: Text(product.name),

                  subtitle: Text(
                    'Code: ${product.code}\n'
                    'Price: \$${product.price.toStringAsFixed(2)}\n'
                    'Category: ${product.category!.text}',
                  ),

                  isThreeLine: true,
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// ======================================
// CATEGORY MODEL
// ======================================

class Category {
  String code;
  String text;

  Category({required this.code, required this.text});

  @override
  String toString() {
    return '$code - $text';
  }
}

// ======================================
// PRODUCT MODEL
// ======================================

class Product {
  String code;
  String name;
  double price;
  Category? category;

  Product({
    required this.code,
    required this.name,
    this.price = 0,
    this.category,
  });
}

// ======================================
// CATEGORY DATA
// ======================================

final List<Category> categories = [
  Category(code: 'CAT01', text: 'Electronics'),

  Category(code: 'CAT02', text: 'Computer Accessories'),

  Category(code: 'CAT03', text: 'Office Supplies'),

  Category(code: 'CAT04', text: 'Furniture'),

  Category(code: 'CAT05', text: 'Others'),
];
