import 'package:flutter/material.dart';
import 'package:modu10_v1/module_16/CRUD/Widget/product_card.dart';
import 'package:modu10_v1/module_16/CRUD/product_cotroller.dart';

class Crud extends StatefulWidget {
  const Crud({super.key});

  @override
  State<Crud> createState() => _CrudState();
}

class _CrudState extends State<Crud> {
  ProductCotroller productCotroller = ProductCotroller();

productDialog({
  String ? id,
  String ? name,
  String ? img,
  int ? qty,
  int ? uniPrice,
  int ? totalPrice,
  required bool isUpdate}){
    TextEditingController productNameController = TextEditingController(text: name);
    TextEditingController productIMGController = TextEditingController(text: img);
    TextEditingController productQNTController = TextEditingController(text: qty != null ? qty.toString() : '');
    TextEditingController productUnitPriceController = TextEditingController(text: uniPrice != null ? uniPrice.toString()  : '');
    TextEditingController productTotalPriceController = TextEditingController(text: totalPrice != null ? totalPrice.toString()  : '');

  showDialog(context: context, builder: (context)=>AlertDialog(
    title: Text(isUpdate ? 'Update product' :'Add product'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: productNameController,
          decoration: InputDecoration(
            labelText: 'Product name'
          ),
        ),
        SizedBox(height: 10,),
        TextField(
          controller: productIMGController,
          decoration: InputDecoration(
            labelText: 'Product image'
          ),
        ),
        SizedBox(height: 10,),
        TextField(
          controller: productQNTController,
          decoration: InputDecoration(
            labelText: 'Product QTY'
          ),
        ),
        SizedBox(height: 10,),
        TextField(
          controller: productUnitPriceController,
          decoration: InputDecoration(
            labelText: 'Product unit price'
          ),
        ),
        SizedBox(height: 10,),
        TextField(
          controller: productTotalPriceController,
          decoration: InputDecoration(
            labelText: 'Product total price'
          ),
        ),
        SizedBox(height: 10,),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
          TextButton(
            onPressed: (){
            Navigator.pop(context);
          }, child: Text(
            'Cancle')),
            ElevatedButton(onPressed: () async{
             isUpdate ? productController.UpdateProduct(id.toString(), productNameController.text,productIMGController.text,int.parse(productQNTController.text),int.parse(productUnitPriceController.text) ,int.parse(productTotalPriceController.text)) : await productController.createProduct(productNameController.text,productIMGController.text,int.parse(productQNTController.text),int.parse(productUnitPriceController.text) ,int.parse(productTotalPriceController.text));
             
             await fetchData();
              
            
            Navigator.pop(context);
            setState(()
             {});
            }, child: Text('Save')),
        ],)
      ],
    ),
  ));
}

  @override
  void initState() {
    // TODO: implement initState
      super.initState();
    productCotroller.fetchProduct;  //video te fetchProduct() dia
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Product Crud',
        style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blueGrey,
      ),

      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: productCotroller.product.length,
        itemBuilder: (BuildContext context, int index) {
          var product = productCotroller.product[index];
          return Product_card(product: product,onDelete: (){
            productCotroller.DeleteProduct(product.sId.toString().then((Value){
            if(value = true){
                  setState(() {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Product Deleted'),
                )
                
            ),
            });
            }else{
             setState(() {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Something is worng'),
                ));
              }
            });
          }, onEdit:(){
            productDialog(name: product.productName,img:product.img,id: product.sId,uniPrice: product.unitPrice,totalPrice: product.totalPrice,qty: product.Qty,isUpdate: true);
          
          },
             );
          }),
    
    floatingActionButton: FloatingActionButton(onPressed: productDialog(isUpdate: false), 
          child: Icon(Icons.add),),
    );

  }
}

