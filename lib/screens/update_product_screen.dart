import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';

class UpdateProductScreen extends StatefulWidget {
  final int id;
  final String title;
  final double price;
  const UpdateProductScreen({super.key, required this.id, required this.title, required this.price});

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ProductProvider>(context);
    provider.updateTitleController.text=widget.title;
    provider.updatePriceController.text=widget.price.toString();
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Product Screen"),
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: provider.globalKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 20),
          child: Column(
            children: [
              SizedBox(height: 20,),
              TextFormField( textCapitalization: TextCapitalization.words, controller: provider.updateTitleController, decoration: InputDecoration(labelText: "Enter title.",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),validator:  (value) {
                if(value==null || value.isEmpty){
                  return "Title is required";
                }
                return null;
              },),
              SizedBox(height: 20,),
              TextFormField(  keyboardType: TextInputType.number, controller: provider.updatePriceController, decoration: InputDecoration(labelText: "Enter price.",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),validator: (value) {
                if(value==null || value.isEmpty){
                  return "Price is required";
                }
                return null;
              },),
              SizedBox(height: 20,),
              ElevatedButton(
                  onPressed: () async {
                    await provider.updateData(context,widget.id);
                    provider.updateTitleController.clear();
                    provider.updatePriceController.clear();
                    Future.delayed(Duration(seconds: 1), () {
                      Navigator.pop(context);
                    });
                  }, child: Text("Update Task"))
            ],
          ),
        ),
      ),
    );
  }
}
