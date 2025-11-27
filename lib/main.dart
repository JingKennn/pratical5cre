import 'package:flutter/material.dart';
import 'package:pratical5/cart_provider.dart';
import 'package:pratical5/item.dart';
import 'package:provider/provider.dart';

import 'cart.dart';


final List<Item>catalog =[
  Item(1, 'Shoes'),
  Item(2, 'Hats'),
  Item(3, 'Shorts'),
  Item(4, 'Shirts'),
  Item(5, 'Tie'),
  Item(6, 'Pants'),
  Item(7, 'Jeans'),
  Item(8, 'Underwear'),
  Item(9, 'Jumpers'),
  Item(10, 'Trousers'),
  Item(11, 'Sleepwear'),
  Item(12, 'Accessorires'),
];

void main() {
  runApp(
    ChangeNotifierProvider(create: (context)=>CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(
              onPressed:(){
                Navigator.push(
                  context,MaterialPageRoute(builder: (BuildContext context)=>CartPage(),
      ),
      );
    },
              icon:Icon(Icons.shopping_cart))
        ],
      ),
      body: Center(
        child: ListView.separated(
          padding: const EdgeInsets.all(8.0),
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            itemBuilder: (BuildContext context,int index){
            return CartItem(index: index);
            },
            separatorBuilder: (BuildContext context,int index) =>Divider(),
            itemCount: catalog.length,
        ),
      ),
    );
  }
}

class CartItem extends StatelessWidget {
  final int index;

  const CartItem({super.key,required this.index});

  @override
  Widget build(BuildContext context) {
    var item = catalog[index];
    return Row(
      children: [
        Text('$item'),
        Expanded(child: SizedBox()),
        Consumer<CartProvider>(builder:(context,cart,child){

        return TextButton(
            onPressed: (){
          cart.add(item);
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$item added into cart.')));
    },
    child: Text('Add'));
        })
      ],
    );
  }
}

