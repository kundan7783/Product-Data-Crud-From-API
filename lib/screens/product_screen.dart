import 'package:flutter/material.dart';
import 'package:getdata_from_api/providers/product_provider.dart';
import 'package:getdata_from_api/screens/add_product_screen.dart';
import 'package:getdata_from_api/screens/update_product_screen.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  void initState() {
    Future.microtask(() => Provider.of<ProductProvider>(context,listen: false).getData(),);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ProductProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Get Data From Api"),
        backgroundColor: Colors.blue,
      ),
      body:
          provider.isLoading
              ? _buildShimmerList()
              : provider.userData.isEmpty
              ? Center(child: Text("No Data Found"))
              : ListView.separated(
                itemCount: provider.userData.length,
                itemBuilder: (context, index) {
                  var product=provider.userData[index];
                  return ListTile(
                      title: Text(product.title ?? ""),
                      subtitle: Text("${product.price}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateProductScreen(id: product.id ?? 0, title: product.title ?? "", price: product.price ?? 0.0,),));
                        }, icon: Icon(Icons.edit,color: Colors.green,)),
                        IconButton(onPressed: (){
                          provider.deleteData(context, product.id ?? 0 );
                        }, icon: Icon(Icons.delete,color: Colors.red,)),
                    ],
                  ),
                  );
                }, separatorBuilder: (BuildContext context, int index) { return Divider(); },
              ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => AddProductScreen(),));
      },child: Icon(Icons.add),),
    );
  }
  Widget _buildShimmerList() {
    return ListView.separated(
      itemCount: 8,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: ListTile(
            title: Container(
              height: 16,
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 8),
            ),
            subtitle: Container(
              height: 14,
              color: Colors.white,
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => const Divider(),
    );
  }
}
