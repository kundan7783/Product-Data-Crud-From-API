import 'dart:convert';

import 'package:getdata_from_api/models/product_model.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  /// get data from api
 static Future<List<ProductModel>> getAllDataFromApi() async {
    try {
      var response = await http
          .get(Uri.parse("https://fakestoreapi.com/products"))
          .timeout(const Duration(seconds: 15), onTimeout: () {
        // Agar 15 second me response nahi mila
        throw Exception("Request timed out. Please try again later.");
      });

      if (response.statusCode == 200) {
        // var responseBody = response.body;
        // List<dynamic> jsonBody = jsonDecode(responseBody);
        // var convertToModel = jsonBody.map((e) => ProductModel.jsonToModel(e)).toList();
        final list = (jsonDecode(response.body) as List)
            .map((e) => ProductModel.jsonToModel(e as Map<String, dynamic>))
            .toList();

        return list;
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

 /// set data from api
 static Future<ProductModel?> setDataFromApi(Map<String, dynamic> productData) async {
   try {
     var response = await http.post(
       Uri.parse("https://fakestoreapi.com/products"),
       headers: {"Content-Type": "application/json"}, // JSON body ke liye
       body: jsonEncode(productData), // Encode kar ke bhejna hoga
     );
     print("Status Code: ${response.statusCode}");
     print("Response Body: ${response.body}");

     if (response.statusCode == 201 || response.statusCode == 200) {
       var jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
       var convertToModel = ProductModel.jsonToModel(jsonBody);
       return convertToModel;
     } else {
       return null;
     }
   } catch (e) {
     print("Error: $e");
     return null;
   }
 }

 /// update data from api
  static Future<ProductModel?> updateDataFromApi({required Map<String,dynamic> updateData , required int id}) async {
   try{
     var response= await http.put(Uri.parse("https://fakestoreapi.com/products/$id"),
         headers: {"Content-Type":"application/json"},
         body: jsonEncode(updateData)
     );
     print("Status Code : ${response.statusCode}");
     print("Update Body : ${response.body}");
     if(response.statusCode == 200){
       var jsonBody=jsonDecode(response.body) as Map<String,dynamic>;
       return ProductModel.jsonToModel(jsonBody);
     }else{
       return null;
     }
   }catch(e){
     print("Error $e");
     return null;
   }

   }

/// delete data from api
 static Future<bool> deleteDataFromApi({required int id}) async {
   try{
     var response = await http.delete(Uri.parse("https://fakestoreapi.com/products/$id"));
     print("Delete Status Code: ${response.statusCode}");
     print("Delete Response Body: ${response.body}");
     if(response.statusCode == 200){
       return true;
     }else{
       return false;
     }
   }catch(e){
     print("Error : $e");
     return false;
   }

 }

}
