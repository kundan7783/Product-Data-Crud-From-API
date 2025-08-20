import 'package:flutter/material.dart';
import 'package:getdata_from_api/providers/product_provider.dart';
import 'package:provider/provider.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ProductProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Product Screen"),
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: provider.globalKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 20),
          child: Column(
            children: [
              SizedBox(height: 20,),
              TextFormField( textCapitalization: TextCapitalization.words, controller: provider.addTitleController, decoration: InputDecoration(labelText: "Enter title.",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),validator:  (value) {
                if(value==null || value.isEmpty){
                  return "Title is required";
                }
                return null;
              },),
              SizedBox(height: 20,),
              TextFormField(  keyboardType: TextInputType.number, controller: provider.addPriceController, decoration: InputDecoration(labelText: "Enter price.",border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),validator: (value) {
                if(value==null || value.isEmpty){
                  return "Price is required";
                }
                return null;
              },),
              SizedBox(height: 20,),
              ElevatedButton(
                  onPressed: () async {
                    await provider.setData(context);
                    provider.addTitleController.clear();
                    provider.addPriceController.clear();
                    Future.delayed(Duration(seconds: 1), () {
                      Navigator.pop(context);
                    });
              }, child: Text("Add Task"))
            ],
          ),
        ),
      ),
    );
  }
}
