import 'package:flutter/material.dart';

void main() {
  runApp(const CampusBitesApp());
}

const Color orange = Color(0xFFFF7139);
const Color darkOrange = Color(0xFFE85D25);
const Color background = Color(0xFFFFF8F3);
const Color darkText = Color(0xFF292321);

class Food {
  final String name;
  final String category;
  final int price;
  final IconData icon;
  final String description;
  final Color color;

  const Food({
    required this.name,
    required this.category,
    required this.price,
    required this.icon,
    required this.description,
    required this.color,
  });
}

class Order {
  final String id;
  final Map<int, int> items;
  final int foodTotal;
  final int deliveryCharge;
  final int total;
  final String deliveryType;
  final String address;
  final String phone;
  int status;

  Order({
    required this.id,
    required this.items,
    required this.foodTotal,
    required this.deliveryCharge,
    required this.total,
    required this.deliveryType,
    required this.address,
    required this.phone,
    this.status = 0,
  });
}

const List<Food> foods = [
  Food(
    name: 'Veg Burger',
    category: 'Fast Food',
    price: 50,
    icon: Icons.lunch_dining,
    description: 'Fresh and delicious vegetable burger',
    color: Color(0xFFFFE0C2),
  ),
  Food(
    name: 'Cheese Pizza',
    category: 'Fast Food',
    price: 100,
    icon: Icons.local_pizza,
    description: 'Cheesy pizza with fresh toppings',
    color: Color(0xFFFFDCCB),
  ),
  Food(
    name: 'Sandwich',
    category: 'Snacks',
    price: 40,
    icon: Icons.breakfast_dining,
    description: 'Crispy sandwich with tasty filling',
    color: Color(0xFFE6F0D9),
  ),
  Food(
    name: 'French Fries',
    category: 'Snacks',
    price: 60,
    icon: Icons.fastfood,
    description: 'Golden crispy potato fries',
    color: Color(0xFFFFE9B8),
  ),
  Food(
    name: 'Cold Coffee',
    category: 'Drinks',
    price: 45,
    icon: Icons.local_cafe,
    description: 'Refreshing chilled coffee',
    color: Color(0xFFE4D9CE),
  ),
  Food(
    name: 'Samosa',
    category: 'Snacks',
    price: 15,
    icon: Icons.bakery_dining,
    description: 'Hot and crispy Indian samosa',
    color: Color(0xFFFFE4B8),
  ),
  Food(
    name: 'Noodles',
    category: 'Fast Food',
    price: 70,
    icon: Icons.ramen_dining,
    description: 'Spicy and delicious noodles',
    color: Color(0xFFFFDCCB),
  ),
  Food(
    name: 'Tea',
    category: 'Drinks',
    price: 10,
    icon: Icons.coffee,
    description: 'Fresh hot tea',
    color: Color(0xFFEAD9C7),
  ),
];

const List<String> categories = [
  'All',
  'Fast Food',
  'Snacks',
  'Drinks',
];

const List<String> orderStatuses = [
  'Order Placed',
  'Preparing Food',
  'Out for Delivery',
  'Delivered',
];

class CampusBitesApp extends StatelessWidget {
  const CampusBitesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Campus Bites',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: orange,
          primary: orange,
          surface: background,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: darkText,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const WelcomePage(),
    );
  }
}

// --------------------------------------------------
// WELCOME PAGE
// --------------------------------------------------

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFF0E5),
              Color(0xFFFFD7BD),
              Color(0xFFFFF8F3),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: orange.withOpacity(0.2),
                        blurRadius: 25,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.restaurant_menu,
                    size: 85,
                    color: orange,
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Campus Bites',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Your campus food, just a tap away!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 45),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AuthPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'FAST  •  FRESH  •  DELICIOUS',
                  style: TextStyle(
                    letterSpacing: 2,
                    color: Colors.black45,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// AUTHENTICATION PAGE
// --------------------------------------------------

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLogin = true;
  bool obscurePassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void submit() {
    if (!isLogin && nameController.text.trim().isEmpty) {
      showMessage(context, 'Please enter your name');
      return;
    }

    if (emailController.text.trim().isEmpty ||
        !emailController.text.contains('@')) {
      showMessage(context, 'Please enter a valid email');
      return;
    }

    if (passwordController.text.length < 4) {
      showMessage(context, 'Password must contain at least 4 characters');
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => MainPage(
          userName: isLogin
              ? (emailController.text.split('@').first)
              : nameController.text.trim(),
          email: emailController.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 85,
                    width: 85,
                    decoration: BoxDecoration(
                      color: orange.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Icon(
                      Icons.restaurant,
                      size: 48,
                      color: orange,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  isLogin ? 'Welcome Back!' : 'Create Account',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isLogin
                      ? 'Login to order your favourite food.'
                      : 'Join Campus Bites and enjoy delicious food.',
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 30),
                if (!isLogin) ...[
                  const Text(
                    'Full Name',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: nameController,
                    decoration: inputDecoration(
                      'Enter your name',
                      Icons.person_outline,
                    ),
                  ),
                  const SizedBox(height: 18),
                ],
                const Text(
                  'Email Address',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: inputDecoration(
                    'Enter your email',
                    Icons.email_outlined,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Password',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: passwordController,
                  obscureText: obscurePassword,
                  decoration: inputDecoration(
                    'Enter your password',
                    Icons.lock_outline,
                  ).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      isLogin ? 'Login' : 'Sign Up',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        isLogin = !isLogin;
                      });
                    },
                    child: Text(
                      isLogin
                          ? "Don't have an account? Sign Up"
                          : 'Already have an account? Login',
                      style: const TextStyle(
                        color: darkOrange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const Center(
                  child: Text(
                    'Demo authentication only',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black45,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// MAIN PAGE
// --------------------------------------------------

class MainPage extends StatefulWidget {
  final String userName;
  final String email;

  const MainPage({
    super.key,
    required this.userName,
    required this.email,
  });

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedTab = 0;
  String selectedCategory = 'All';
  String searchText = '';

  final Map<int, int> cart = {};
  final List<Order> orders = [];

  int get cartCount {
    return cart.values.fold(0, (sum, quantity) => sum + quantity);
  }

  int get cartTotal {
    int total = 0;
    cart.forEach((index, quantity) {
      total += foods[index].price * quantity;
    });
    return total;
  }

  void addToCart(int index) {
    setState(() {
      cart[index] = (cart[index] ?? 0) + 1;
    });
  }

  void removeFromCart(int index) {
    setState(() {
      if (!cart.containsKey(index)) return;

      if (cart[index]! > 1) {
        cart[index] = cart[index]! - 1;
      } else {
        cart.remove(index);
      }
    });
  }

  void openCheckout() {
    if (cart.isEmpty) {
      showMessage(context, 'Your cart is empty!');
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutPage(
          items: Map<int, int>.from(cart),
          onOrderPlaced: (order) {
            setState(() {
              orders.insert(0, order);
              cart.clear();
              selectedTab = 2;
            });
          },
        ),
      ),
    );
  }

  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const WelcomePage()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final titles = [
      'Discover Food',
      'Your Cart',
      'My Orders',
      'My Profile',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[selectedTab],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          if (selectedTab == 0)
            IconButton(
              onPressed: () {
                setState(() {
                  selectedTab = 1;
                });
              },
              icon: Stack(
                children: [
                  const Icon(Icons.shopping_bag_outlined, size: 27),
                  if (cartCount > 0)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: CircleAvatar(
                        radius: 8,
                        backgroundColor: orange,
                        child: Text(
                          '$cartCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: selectedTab,
        children: [
          buildHome(),
          buildCart(),
          buildOrders(),
          buildProfile(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) {
          setState(() {
            selectedTab = index;
          });
        },
        backgroundColor: Colors.white,
        indicatorColor: orange.withOpacity(0.15),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: orange),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart, color: orange),
            label: 'Cart',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long, color: orange),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: orange),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // HOME SCREEN

  Widget buildHome() {
    final filteredFoods = List.generate(foods.length, (index) => index)
        .where((index) {
      final food = foods[index];

      final categoryMatches = selectedCategory == 'All' ||
          food.category == selectedCategory;

      final searchMatches =
      food.name.toLowerCase().contains(searchText.toLowerCase());

      return categoryMatches && searchMatches;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 5, 18, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [orange, darkOrange],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, ${widget.userName}!',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Hungry?',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const Text(
                        'Delicious food is waiting for you.',
                        style: TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 15),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Order Now  →',
                          style: TextStyle(
                            color: darkOrange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.fastfood,
                  size: 85,
                  color: Colors.white,
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          TextField(
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
            decoration: inputDecoration(
              'Search your favourite food...',
              Icons.search,
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Categories',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 43,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 9),
              itemBuilder: (context, index) {
                final category = categories[index];
                final selected = selectedCategory == category;

                return ChoiceChip(
                  label: Text(category),
                  selected: selected,
                  selectedColor: orange,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : darkText,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                  side: BorderSide(
                    color: selected ? orange : Colors.black12,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Popular Food',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${filteredFoods.length} items',
                style: const TextStyle(color: Colors.black54),
              ),
            ],
          ),
          const SizedBox(height: 15),
          if (filteredFoods.isEmpty)
            const Padding(
              padding: EdgeInsets.all(35),
              child: Center(
                child: Text('No food items found.'),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredFoods.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 13,
                mainAxisSpacing: 13,
                childAspectRatio: 0.73,
              ),
              itemBuilder: (context, position) {
                final index = filteredFoods[position];
                return foodCard(index);
              },
            ),
        ],
      ),
    );
  }

  Widget foodCard(int index) {
    final food = foods[index];
    final quantity = cart[index] ?? 0;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: food.color,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  food.icon,
                  size: 65,
                  color: darkOrange,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              food.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              food.category,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 9),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '₹${food.price}',
                  style: const TextStyle(
                    color: darkOrange,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (quantity == 0)
                  InkWell(
                    onTap: () => addToCart(index),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: orange,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  )
                else
                  Row(
                    children: [
                      quantityButton(
                        Icons.remove,
                            () => removeFromCart(index),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 7),
                        child: Text(
                          '$quantity',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      quantityButton(
                        Icons.add,
                            () => addToCart(index),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget quantityButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: orange.withOpacity(0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 17, color: darkOrange),
      ),
    );
  }

  // CART SCREEN

  Widget buildCart() {
    if (cart.isEmpty) {
      return emptyState(
        Icons.shopping_bag_outlined,
        'Your cart is empty',
        'Add some delicious food to get started.',
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              const Text(
                'Your Items',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              ...cart.entries.map((entry) {
                final food = foods[entry.key];
                final quantity = entry.value;

                return Container(
                  margin: const EdgeInsets.only(bottom: 13),
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 65,
                        width: 65,
                        decoration: BoxDecoration(
                          color: food.color,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          food.icon,
                          size: 35,
                          color: darkOrange,
                        ),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              food.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              '₹${food.price} × $quantity',
                              style: const TextStyle(
                                color: Colors.black54,
                              ),
                            ),
                            Text(
                              '₹${food.price * quantity}',
                              style: const TextStyle(
                                color: darkOrange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          quantityButton(
                            Icons.remove,
                                () => removeFromCart(entry.key),
                          ),
                          Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 8),
                            child: Text('$quantity'),
                          ),
                          quantityButton(
                            Icons.add,
                                () => addToCart(entry.key),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(25),
            ),
          ),
          child: Column(
            children: [
              priceRow('Subtotal', '₹$cartTotal'),
              const SizedBox(height: 10),
              priceRow('Delivery charge', '₹20'),
              const Divider(height: 25),
              priceRow(
                'Estimated total',
                '₹${cartTotal + 20}',
                bold: true,
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                height: 53,
                child: ElevatedButton(
                  onPressed: openCheckout,
                  style: mainButtonStyle(),
                  child: const Text('Proceed to Checkout'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ORDERS SCREEN

  Widget buildOrders() {
    if (orders.isEmpty) {
      return emptyState(
        Icons.receipt_long_outlined,
        'No orders yet',
        'Your placed orders will appear here.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(18),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Order #${order.id.substring(order.id.length - 6)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    '₹${order.total}',
                    style: const TextStyle(
                      color: darkOrange,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '${order.items.entries.map((e) => '${foods[e.key].name} × ${e.value}').join(', ')}',
                style: const TextStyle(color: Colors.black54),
              ),
              const Divider(height: 25),
              Row(
                children: [
                  const Icon(
                    Icons.local_shipping_outlined,
                    color: orange,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      orderStatuses[order.status],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      showOrderDetails(order);
                    },
                    child: const Text('Details'),
                  ),
                ],
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: (order.status + 1) / orderStatuses.length,
                  minHeight: 7,
                  backgroundColor: Colors.grey.shade200,
                  color: orange,
                ),
              ),
              const SizedBox(height: 12),
              if (order.status < orderStatuses.length - 1)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        order.status++;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: darkOrange,
                      side: const BorderSide(color: orange),
                    ),
                    child: const Text('Simulate Next Status'),
                  ),
                )
              else
                const Text(
                  'Order completed successfully!',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  void showOrderDetails(Order order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Order Details',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 18),
              Text('Order ID: ${order.id}'),
              const SizedBox(height: 8),
              Text('Order type: ${order.deliveryType}'),
              const SizedBox(height: 8),
              Text('Phone: ${order.phone}'),
              const SizedBox(height: 8),
              if (order.address.isNotEmpty)
                Text('Address: ${order.address}'),
              const SizedBox(height: 8),
              Text('Status: ${orderStatuses[order.status]}'),
              const SizedBox(height: 8),
              Text(
                'Total: ₹${order.total}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: darkOrange,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: mainButtonStyle(),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // PROFILE SCREEN

  Widget buildProfile() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            height: 115,
            width: 115,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [orange, darkOrange],
              ),
              borderRadius: BorderRadius.circular(40),
            ),
            child: const Icon(
              Icons.person,
              color: Colors.white,
              size: 70,
            ),
          ),
          const SizedBox(height: 17),
          Text(
            widget.userName,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            widget.email,
            style: const TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 30),
          profileTile(
            Icons.shopping_bag_outlined,
            'My Orders',
            'View your previous orders',
                () {
              setState(() {
                selectedTab = 2;
              });
            },
          ),
          profileTile(
            Icons.help_outline,
            'Help & Support',
            'Contact campus canteen support',
                () {
              showMessage(context, 'Contact your campus canteen for help.');
            },
          ),
          profileTile(
            Icons.info_outline,
            'About Campus Bites',
            'Version 1.0.0',
                () {
              showAboutDialog(
                context: context,
                applicationName: 'Campus Bites',
                applicationVersion: '1.0.0',
                applicationLegalese: 'A college canteen ordering demo app.',
              );
            },
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            height: 53,
            child: OutlinedButton.icon(
              onPressed: logout,
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget profileTile(
      IconData icon,
      String title,
      String subtitle,
      VoidCallback onTap,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: orange.withOpacity(0.12),
          child: Icon(icon, color: darkOrange),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }

  Widget emptyState(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 85,
              color: orange.withOpacity(0.6),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),
            if (selectedTab == 1)
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    selectedTab = 0;
                  });
                },
                style: mainButtonStyle(),
                child: const Text('Explore Food'),
              ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// CHECKOUT PAGE
// --------------------------------------------------

class CheckoutPage extends StatefulWidget {
  final Map<int, int> items;
  final Function(Order) onOrderPlaced;

  const CheckoutPage({
    super.key,
    required this.items,
    required this.onOrderPlaced,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final addressController = TextEditingController();
  final phoneController = TextEditingController();

  String deliveryType = 'Delivery';

  int get foodTotal {
    int total = 0;
    widget.items.forEach((index, quantity) {
      total += foods[index].price * quantity;
    });
    return total;
  }

  int get deliveryCharge => deliveryType == 'Delivery' ? 20 : 0;

  int get total => foodTotal + deliveryCharge;

  @override
  void dispose() {
    addressController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void placeOrder() {
    final phone = phoneController.text.trim();

    if (phone.length != 10 || int.tryParse(phone) == null) {
      showMessage(context, 'Enter a valid 10-digit phone number');
      return;
    }

    if (deliveryType == 'Delivery' &&
        addressController.text.trim().isEmpty) {
      showMessage(context, 'Please enter your delivery address');
      return;
    }

    final order = Order(
      id: 'CB${DateTime.now().millisecondsSinceEpoch}',
      items: Map<int, int>.from(widget.items),
      foodTotal: foodTotal,
      deliveryCharge: deliveryCharge,
      total: total,
      deliveryType: deliveryType,
      address: deliveryType == 'Delivery'
          ? addressController.text.trim()
          : 'Canteen Pickup',
      phone: phone,
    );

    widget.onOrderPlaced(order);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 75,
              ),
              const SizedBox(height: 15),
              const Text(
                'Order Placed!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Your food order has been placed successfully.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  Navigator.pop(context);
                },
                style: mainButtonStyle(),
                child: const Text('Continue'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Delivery Option',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: deliveryOption(
                    'Delivery',
                    Icons.delivery_dining,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: deliveryOption(
                    'Pickup',
                    Icons.storefront,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            if (deliveryType == 'Delivery') ...[
              const Text(
                'Delivery Address',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 9),
              TextField(
                controller: addressController,
                maxLines: 3,
                decoration: inputDecoration(
                  'Enter your full address',
                  Icons.location_on_outlined,
                ),
              ),
              const SizedBox(height: 20),
            ],
            const Text(
              'Contact Number',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 9),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              decoration: inputDecoration(
                'Enter 10-digit mobile number',
                Icons.phone_outlined,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Order Summary',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  ...widget.items.entries.map((entry) {
                    final food = foods[entry.key];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: priceRow(
                        '${food.name} × ${entry.value}',
                        '₹${food.price * entry.value}',
                      ),
                    );
                  }),
                  const Divider(height: 20),
                  priceRow('Food Total', '₹$foodTotal'),
                  const SizedBox(height: 12),
                  priceRow('Delivery Charge', '₹$deliveryCharge'),
                  const Divider(height: 22),
                  priceRow(
                    'Grand Total',
                    '₹$total',
                    bold: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: placeOrder,
                style: mainButtonStyle(),
                child: Text(
                  'Place Order • ₹$total',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Center(
              child: Text(
                'Demo checkout. No real payment is processed.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black45,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget deliveryOption(String type, IconData icon) {
    final selected = deliveryType == type;

    return InkWell(
      onTap: () {
        setState(() {
          deliveryType = type;
        });
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: selected ? orange.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? orange : Colors.black12,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: selected ? darkOrange : Colors.black54,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              type,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: selected ? darkOrange : darkText,
              ),
            ),
            Text(
              type == 'Delivery' ? '₹20 fee' : 'Free',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// COMMON HELPERS
// --------------------------------------------------

// IMPORTANT: This function returns InputDecoration,
// not Widget. This fixes the error in your old code.

InputDecoration inputDecoration(
    String hint,
    IconData icon,
    ) {
  return InputDecoration(
    hintText: hint,
    prefixIcon: Icon(icon, color: orange),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 17,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(color: Color(0xFFECE4DE)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(
        color: orange,
        width: 1.5,
      ),
    ),
  );
}

ButtonStyle mainButtonStyle() {
  return ElevatedButton.styleFrom(
    backgroundColor: orange,
    foregroundColor: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  );
}

Widget priceRow(
    String title,
    String value, {
      bool bold = false,
    }) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: TextStyle(
          fontSize: bold ? 17 : 14,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          color: bold ? darkText : Colors.black54,
        ),
      ),
      Text(
        value,
        style: TextStyle(
          fontSize: bold ? 19 : 14,
          fontWeight: FontWeight.bold,
          color: bold ? darkOrange : darkText,
        ),
      ),
    ],
  );
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      behavior: SnackBarBehavior.floating,
      backgroundColor: darkText,
    ),
  );
}