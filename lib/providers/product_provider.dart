import 'package:flutter/material.dart';
import 'package:getdata_from_api/models/product_model.dart';
import 'package:getdata_from_api/services/api_services.dart';

class ProductProvider with ChangeNotifier {
  final TextEditingController addTitleController = TextEditingController();
  final TextEditingController addPriceController = TextEditingController();

  final TextEditingController updateTitleController = TextEditingController();
  final TextEditingController updatePriceController = TextEditingController();

  var globalKey = GlobalKey<FormState>();
  List<ProductModel> userData = [];
  bool isLoading = false;

  Future<void> getData() async {
    isLoading = true;
    notifyListeners();

    var data = await ApiServices.getAllDataFromApi();
    if (data.isNotEmpty) {
      userData = data;
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> setData(BuildContext context) async {
    var addData = {
      "title": addTitleController.text,
      "price": addPriceController.text,
    };
    var addSuccess = await ApiServices.setDataFromApi(addData);
    if (addSuccess != null) {
      userData.add(addSuccess);
      notifyListeners();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Add Product Successfully")));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error")));
    }
  }

  Future<void> updateData(BuildContext context, int id) async {
    var uData = {
      "title": updateTitleController.text,
      "price": double.tryParse(updatePriceController.text) ?? 0.0,
    };

    var updateSuccess = await ApiServices.updateDataFromApi(
      updateData: uData,
      id: id,
    );

    if (updateSuccess != null) {
      // list me index find karo jis product ka id match kare
      int index = userData.indexWhere((element) => element.id == id);

      if (index != -1) {
        userData[index] = updateSuccess;
        notifyListeners();
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Product Updated Successfully")));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error Not Update")));
    }
  }

  Future<void> deleteData(BuildContext context, int id) async {
    var deleteSuccess = await ApiServices.deleteDataFromApi(id: id);
    if (deleteSuccess) {
      int index = userData.indexWhere((element) => element.id == id);

      if (index != -1) {
        userData.removeAt(index);
        notifyListeners();

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Product Deleted Successfully")));
      }
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: Product Not Deleted")));
    }
  }
}
