import 'package:flutter/material.dart';
import '../models/menu_item.dart';
import 'receipt_screen.dart';

class NewBillScreen extends StatefulWidget {

  const NewBillScreen({super.key});
  @override
  State<NewBillScreen>createState()=>_NewBillScreenState();
}
class _NewBillScreenState extends State<NewBillScreen>{

  TextEditingController searchController=TextEditingController();
  bool showSearch=false;
  String selectedCategory='All';
  List<String> categories=['All','Coffee','Bakery','Drinks'];
  List<MenuItem>menuList=[
    MenuItem(name: "cappuccino", category: "Coffee", price: 4.5,quantity:1 ,icon: Icons.coffee),
    MenuItem(name: "croissant", category: "Bakery", price: 3.75,quantity:2 ,icon: Icons.bakery_dining),
    MenuItem(name: "Latte", category: "Coffee", price: 5.00,quantity:1 ,icon: Icons.local_cafe),
    MenuItem(name: "Espresso", category: "Coffee", price: 3.25,quantity:1 ,icon: Icons.coffee_maker),
    MenuItem(name: "Blueberry Muffin", category: "Bakery", price: 4.00,quantity:1 ,icon: Icons.cake),
    MenuItem(name: "Iced Lemonade", category: "Drinks", price: 3.50,quantity:0 ,icon: Icons.local_drink),

  ];
// function for  recording the increment and decreament of the itema
  void incrementQty(MenuItem item ){
    setState((){
      item.quantity++;
    });
  }
  void decrementQty(MenuItem item){
    setState(() {
      if (item.quantity>0){
        item.quantity--;
      }
    });
  }
  List<MenuItem> getFilteredItems(){
    String query=
        searchController.text.trim().toLowerCase();
    return menuList.where((item){
      bool matchCat =
          selectedCategory == 'All' || item.category == selectedCategory;
      bool matchSearch=
          item.name.toLowerCase().contains(query);
      return matchCat && matchSearch;
    }).toList();
  }

  // --- Step D Start: Calculation & Navigation Functions ---
  double getSubtotal() {
    double total = 0;
    for (var item in menuList) {
      total += item.price * item.quantity;
    }
    return total;
  }

  double getTax() => getSubtotal() * 0.08;

  double getGrandTotal() => getSubtotal() + getTax();

  Future<void> openReceipt() async {
    List<MenuItem> orderedItems =
        menuList.where((item) => item.quantity > 0).toList();

    if (orderedItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select at least 1 item!")),
      );
      return;
    }

    final resetOrder = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReceiptScreen(
          items: orderedItems,
          subtotal: getSubtotal(),
          tax: getTax(),
          total: getGrandTotal(),
        ),
      ),
    );

    if (resetOrder == true) {
      setState(() {
        for (var item in menuList) {
          item.quantity = 0;
        }
      });
    }
  }


  @override
  Widget build(BuildContext context){
    List<MenuItem>filteredList=getFilteredItems();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
        leading:IconButton(
          icon:const Icon(
            Icons.arrow_back,
            color: Colors.black,

          ),
            onPressed:(){},
        ),
        centerTitle: true,
        title: const Text(
          'New Bill',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30,

          ),
      ),
        actions:[
          IconButton(
            icon:Icon(
                Icons.search,
              color: Colors.black,
            ),
           onPressed: (){
              setState(() {
                showSearch=!showSearch;
                if(!showSearch){
                  searchController.clear();
                }
              });
           },
          ),
        ],

      ),
      body: Padding(
        padding:const EdgeInsets.symmetric(horizontal: 16),
        child: Column (
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if(showSearch)
              Padding(
                  padding: const EdgeInsets.only(bottom:10),
                child: TextField(
                  controller: searchController,
                  onChanged:(value){
                    setState(() {

                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Search item...",
                      prefixIcon: const Icon(Icons.search),
                    border:OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

              ),
            SizedBox(
               height: 40,
                child:ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context,index){
                    String cat = categories[index];
                    bool isSelected =selectedCategory==cat;
                    return GestureDetector(
                      onTap: (){
                        setState(() {
                          selectedCategory=cat;
                        });
                      },
                      child:Container(
                        margin:const EdgeInsets.only(right:10),
                        padding:const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.grey[300]
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child:Center(
                          child: Text(
                           cat,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: isSelected
                                ? FontWeight.bold:FontWeight.normal,
                              color:Colors.black87,

                            ),
                          ),
                      ),

                      )
                    );

                  },
                ),

            ),

            // --- Step C Start: Menu Items List (- 1 + buttons) ---
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: filteredList.length,
                itemBuilder: (context, index) {
                  MenuItem item = filteredList[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            item.icon,
                            size: 28,
                            color: Colors.brown,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "\$${item.price.toStringAsFixed(2)}",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => decrementQty(item),
                              child: CircleAvatar(
                                radius: 14,
                                backgroundColor: Colors.grey[200],
                                child: const Icon(
                                  Icons.remove,
                                  size: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                "${item.quantity}",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => incrementQty(item),
                              child: CircleAvatar(
                                radius: 14,
                                backgroundColor: Colors.grey[200],
                                child: const Icon(
                                  Icons.add,
                                  size: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

          ],
        ),
      ),

      // --- Step D Start: Bottom Bill Summary Card ---
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Subtotal:", style: TextStyle(fontSize: 15)),
                Text(
                  "\$${getSubtotal().toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 15),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Tax (8%):", style: TextStyle(fontSize: 15)),
                Text(
                  "\$${getTax().toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 15),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Grand Total:",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                Text(
                  "\$${getGrandTotal().toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3B77BC),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: openReceipt,
                child: const Text(
                  "Print Receipt",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}