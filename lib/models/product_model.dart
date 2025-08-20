class ProductModel {
   final int? id;
   final String? title;
   final  double? price;

   ProductModel(this.id,this.title, this.price);

    static ProductModel jsonToModel(Map<String,dynamic> getData){
      return ProductModel(getData['id'], getData['title'], double.tryParse(getData["price"].toString()));
    }
}