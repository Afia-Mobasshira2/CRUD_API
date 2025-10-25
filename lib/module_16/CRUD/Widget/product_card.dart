import 'package:flutter/material.dart';
import 'model/product_model.dart';

class Product_card extends StatelessWidget {
  final Data product;
  final VoidCallback onDelete;
    final VoidCallback onEdit;

  const Product_card({
    required this.product,
    required this.onDelete,
    required this.onEdit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        child: Column(
          children: [
            SizedBox(
              height: 120,
              child: Image.network(
              product.img != null && product.img.toString().startsWith('http')  ?
              product.img.toString() :'https://png.pngtree.com/png-vector/20221125/ourmid/pngtree-no-image-available-icon-flatvector-illustration-blank-avatar-modern-vector-png-image_40962406.jpg'), 
            ),
            Text(product.productName.toString(),
            style: TextStyle(
              fontSize: 19,
              color: Colors.black87,
              fontWeight: FontWeight.bold
            ),
            ),
            Text('Price \$${product.unitPrice} | QTY ${product.qty}',
             style: TextStyle(
              fontSize: 15,
              color: Colors.black54,
              )
            ),
      
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(onPressed: (){}, icon: Icon(Icons.edit,color: Colors.amber,)),
                IconButton(onPressed: onDelete, icon: Icon(Icons.delete,color: Colors.grey,))
              ],
            )
          ],
        ),
      ),
    );
     }
}