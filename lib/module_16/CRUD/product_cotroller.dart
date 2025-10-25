import 'dart:convert';
import 'dart:io';

import 'package:modu10_v1/module_16/CRUD/urls/urls.dart';

import 'model/product_model.dart';
import 'package:http/http.dart'; as http;

class ProductCotroller {
  List<Data>product =[];

  Future fetchProduct  async (){
    final response = await http.get(Uri.parse(Urls.readProduct));
    
    print(response.statusCode);
    print(response.body);
     
     if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      ProductModel model = ProductModel.fromJson(data);
      product = model.data ?? [];

     }
  }

Future<bool>CreateProduct(String  name,String  img,int  qty,int  uniPrice,int  totalPrice,)
  final Response = await http.post(Uri.parse(Urls.CreateProduct),
  headers:{'ContentType' : 'application/json'},
   body: jsonEncode(
      {
      "ProductName" : name,
      "ProductCode" : DateTime.now().microsecondsSinceEpoch,
      "Img" : img,
      "Qty" : qty,
      "UnitPrice": unitPrice,
      "TotalPrice": totalPrice
    })
  );

  print(response.statusCode);
    print(response.body);

  if(resposse.statusCode ==200){
      return true;
  }else{
    return false;
  }

Future<bool>UpdateProduct(String productId,String  name,String  img,int  qty,int  uniPrice,int  totalPrice,)
  final Response = await http.post(Uri.parse(Urls.updateProduct(productId)),
  headers:{'ContentType' : 'application/json'},
   body: jsonEncode(
      {
      "ProductName" : name,
      "ProductCode" : DateTime.now().microsecondsSinceEpoch,
      "Img" : img,
      "Qty" : qty,
      "UnitPrice": unitPrice,
      "TotalPrice": totalPrice
    })
  );

  print(response.statusCode);
    print(response.body);

  if(resposse.statusCode ==200){
      return true;
  }else{
    return false;
  }



  Future<bool> DeleteProduct(String productId) async{
    final response = await http.get(Uri.parse(Urls.deleteProduct(productId)));
  
   if(response.statusCode == 200){
    await fetchProduct();
    return true;
   }else{
    return false;
   }
  }
     



}
