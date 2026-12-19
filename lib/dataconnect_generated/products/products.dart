library products_connector;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_product.dart';

part 'update_product_status.dart';

part 'list_products.dart';

part 'get_product.dart';







class ProductsConnector {
  
  
  CreateProductVariablesBuilder createProduct ({required String id, required String name, }) {
    return CreateProductVariablesBuilder(dataConnect, id: id,name: name,);
  }
  
  
  UpdateProductStatusVariablesBuilder updateProductStatus ({required String id, required String status, }) {
    return UpdateProductStatusVariablesBuilder(dataConnect, id: id,status: status,);
  }
  
  
  ListProductsVariablesBuilder listProducts () {
    return ListProductsVariablesBuilder(dataConnect, );
  }
  
  
  GetProductVariablesBuilder getProduct ({required String id, }) {
    return GetProductVariablesBuilder(dataConnect, id: id,);
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'europe-central2',
    'products',
    'sandboxapp1',
  );

  ProductsConnector({required this.dataConnect});
  static ProductsConnector get instance {
    
    return ProductsConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
