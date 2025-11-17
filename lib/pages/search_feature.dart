import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchFeature extends StatefulWidget {
  const SearchFeature({super.key});

  @override
  State<SearchFeature> createState() => _SearchFeatureState();
}

class _SearchFeatureState extends State<SearchFeature> {
  List<Map> products = [
    {
      "image":
          "https://plus.unsplash.com/premium_photo-1664392147011-2a720f214e01?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      "title": "Brown Women Bag",
      "price": 70,
    },
    {
      "image":
          "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      "title": "White Watch 40",
      "price": 130,
    },
    {
      "image":
          "https://images.unsplash.com/photo-1541643600914-78b084683601?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      "title": "Men Chanel Perfume",
      "price": 2000,
    },
    {
      "image":
          "https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D",
      "title": "Black Modern Glasses",
      "price": 1400,
    },
    {
      "image":
          "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fHByb2R1Y3R8ZW58MHx8MHx8fDA%3D",
      "title": "Men Nike Shoes",
      "price": 150,
    },
  ];

  List<Map> filterList = [];
  @override
  void initState() {
    filterList = products;
    super.initState();
  }

  void _searchFunction(String keyWord) {
    setState(() {
      filterList = products.where((product) {
        final title = product['title'].toString().toLowerCase();
        final input = keyWord.toLowerCase();
        return title.startsWith(input);
      }).toList();
    });
  }
  void _searchFunction2(String keyWord) {
    setState(() {
      filterList = products.where((product) {
        final title = product['title'].toString().toLowerCase();
        final input = keyWord.toLowerCase();
        return title.contains(input);
      }).toList();
    });
  }
  void _filterPrice(){

    setState(() {
      filterList=List<Map>.from(products);
      //a اعلى قيمة
      // b اقل قيمة
      // هيك هي ال function
      filterList.sort((a, b) => b['price'].compareTo(a['price']));
    });
    return;
  }

  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            SizedBox(
              height: 120,
            ),
            SizedBox(
              height: 45,
              child: TextField(
                controller: _controller,
                onChanged: _searchFunction,
                cursorColor: Colors.black,
                cursorHeight: 20,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: _controller.text !=""&& _controller.text.isNotEmpty ?
                    GestureDetector(
                        onTap: () {
                          setState(() {
                            _controller.clear();
                            filterList = products;
                          });
                        },
                        child: Icon(Icons.clear, color: Colors.pink)):SizedBox.shrink(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 15),
                    hintText: "Search",
                    enabledBorder: OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                SizedBox(width: 10,),
                GestureDetector(
                  onTap: (){
                    _searchFunction2("");
                  },
                  child: Container(
                    width: 70,
                    height: 30,
                    child: Center(child: Text("All",style: TextStyle(color: Colors.white),)),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                GestureDetector(
                  onTap: (){
                    _searchFunction2("Men");
                  },
                  child: Container(
                    width: 70,
                    height: 30,
                    child: Center(child: Text("Men")),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                GestureDetector(
                  onTap: (){
                    _searchFunction2("Women");
                  },
                  child: Container(
                    width: 70,
                    height: 30,
                    child: Center(child: Text("Women")),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                GestureDetector(
                  onTap: (){
                    _filterPrice();
                  },
                  child: Row(
                    children: [
                      Icon(Icons.filter_alt,color: Colors.white,),
                      Text("Highest to Lowst " , style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),)
                    ],
                  ),
                )
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Column(
              children: List.generate(filterList.length, (index) {
                final product = filterList[index];
                return ListTile(
                  contentPadding: EdgeInsets.symmetric(vertical: 10),
                  leading: Container(
                    height: 200,
                    width: 70,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        product['image'],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  title: Text(
                    product['title'],
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  trailing: Text(
                    "${product['price']}\$ ",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
