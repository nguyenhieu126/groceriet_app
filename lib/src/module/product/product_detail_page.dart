import 'package:flutter/material.dart';
import 'package:groceriet_app/src/module/login/login_page.dart';

class ProductDetailPage extends StatefulWidget {
  @override
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int quantity = 1;
  var reviews = ["so delicious!", "I love it!"];
  var nutritions = ["Calories: 95", "Carbs: 25g", "Fiber: 4g"];
  var colorLoveProduct = Colors.grey;
  var colorDecreaseButton = Colors.grey;
  var colorIncreaseButton = Colors.green;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    _buildTitleSection(),
                    Padding(
                      padding: EdgeInsets.fromLTRB(20, 0, 0, 0),
                      child: Text(
                        "1kg, Price",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ),
                    _buildQuantitySection(),
                    _buildDescriptionSection(
                      "Description",
                      "This is a fresh apple that is perfect for making delicious apple pies and snacks. It has a sweet and crisp flavor that will satisfy your taste buds.",
                    ),
                    _buildNutritionSection(nutritions),
                    _buildReviewSection(reviews),
                  ],
                ),
              ),
            ),
            _buildAddToCartButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Stack(
      children: [
        Container(
          height: 300,
          width: double.infinity,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey,
            image: DecorationImage(
              image: AssetImage("assets/images/product01.png"),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        Positioned(
          top: 10,
          left: 10,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            child: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                gotoBack();
              },
            ),
          ),
        ),
        Positioned(
          top: 10,
          right: 10,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            child: IconButton(
              icon: Icon(Icons.shopping_cart),
              onPressed: () {
                gotoCart();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitleSection() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 10, 10, 0),
      child: Row(
        children: [
          Text(
            "Fresh Apples",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          IconButton(
            icon: Icon(
              Icons.favorite_border,
              color: colorLoveProduct,
              size: 36,
            ),
            onPressed: () {
              loveProduct();
            },
          ),
        ],
      ),
    );
  }

  void loveProduct() {
    setState(() {
      colorLoveProduct = colorLoveProduct == Colors.grey
          ? Colors.red
          : Colors.grey;
    });
  }

  Widget _buildQuantitySection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 20, 20, 0),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.remove, color: colorDecreaseButton),
            iconSize: 30,
            onPressed: () {
              decreaseNumber();
            },
          ),
          const SizedBox(width: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade500),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              "$quantity",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 10),
          IconButton(
            icon: Icon(Icons.add, color: colorIncreaseButton),
            iconSize: 30,
            onPressed: () {
              increaseNumber();
            },
          ),
          const Spacer(), // Add Spacer to push the button to the right
          const Text(
            "\$4.99",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection(String title, String description) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
        child: ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: EdgeInsets.zero,
          title: Text(title, style: TextStyle(fontSize: 18)),
          trailing: Icon(Icons.keyboard_arrow_down),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                description,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionSection(List<String> nutritions) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),

      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
        child: ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: EdgeInsets.zero,
          title: Text("Nutritions", style: TextStyle(fontSize: 18)),
          trailing: Icon(Icons.keyboard_arrow_down),
          children: [
            for (var nutrition in nutritions)
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  nutrition,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewSection(List<String> reviews) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),

      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
        child: ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: EdgeInsets.zero,
          title: Text("Reviews", style: TextStyle(fontSize: 18)),
          trailing: Icon(Icons.keyboard_arrow_down),
          children: [
            for (var review in reviews)
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  review,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddToCartButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: () {
            addToCart();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: Text(
            "Add to Cart",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  void gotoBack() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  void gotoCart() {
    // Navigate to the cart page
  }

  void increaseNumber() {
    setState(() {
      if (quantity < 5) {
        quantity++;
      }
      updateColorButtons();
    });
  }

  void decreaseNumber() {
    setState(() {
      if (quantity > 1) {
        quantity--;
      }
      updateColorButtons();
    });
  }

  void updateColorButtons() {
    if (quantity == 5) {
      colorIncreaseButton = Colors.grey;
    } else {
      colorIncreaseButton = Colors.green;
    }
    if (quantity == 1) {
      colorDecreaseButton = Colors.grey;
    } else {
      colorDecreaseButton = Colors.green;
    }
  }

  void addToCart() {
    // Handle add to cart logic here
  }
}
