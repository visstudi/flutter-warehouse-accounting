# products_connector SDK

## Installation
```sh
flutter pub get firebase_data_connect
flutterfire configure
```
For more information, see [Flutter for Firebase installation documentation](https://firebase.google.com/docs/data-connect/flutter-sdk#use-core).

## Data Connect instance
Each connector creates a static class, with an instance of the `DataConnect` class that can be used to connect to your Data Connect backend and call operations.

### Connecting to the emulator

```dart
String host = 'localhost'; // or your host name
int port = 9399; // or your port number
ProductsConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### ListProducts
#### Required Arguments
```dart
// No required arguments
ProductsConnector.instance.listProducts().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListProductsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await ProductsConnector.instance.listProducts();
ListProductsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = ProductsConnector.instance.listProducts().ref();
ref.execute();

ref.subscribe(...);
```


### GetProduct
#### Required Arguments
```dart
String id = ...;
ProductsConnector.instance.getProduct(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetProductData, GetProductVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await ProductsConnector.instance.getProduct(
  id: id,
);
GetProductData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = ProductsConnector.instance.getProduct(
  id: id,
).ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### CreateProduct
#### Required Arguments
```dart
String name = ...;
ProductsConnector.instance.createProduct(
  name: name,
).execute();
```

#### Optional Arguments
We return a builder for each query. For CreateProduct, we created `CreateProductBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class CreateProductVariablesBuilder {
  ...
 
  CreateProductVariablesBuilder id(String? t) {
   _id.value = t;
   return this;
  }
  CreateProductVariablesBuilder description(String? t) {
   _description.value = t;
   return this;
  }
  CreateProductVariablesBuilder imageUrl(String? t) {
   _imageUrl.value = t;
   return this;
  }
  CreateProductVariablesBuilder status(String? t) {
   _status.value = t;
   return this;
  }
  CreateProductVariablesBuilder takenAt(Timestamp? t) {
   _takenAt.value = t;
   return this;
  }
  CreateProductVariablesBuilder takenById(String? t) {
   _takenById.value = t;
   return this;
  }

  ...
}
ProductsConnector.instance.createProduct(
  name: name,
)
.id(id)
.description(description)
.imageUrl(imageUrl)
.status(status)
.takenAt(takenAt)
.takenById(takenById)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<CreateProductData, CreateProductVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ProductsConnector.instance.createProduct(
  name: name,
);
CreateProductData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;

final ref = ProductsConnector.instance.createProduct(
  name: name,
).ref();
ref.execute();
```


### UpdateProductStatus
#### Required Arguments
```dart
String id = ...;
String status = ...;
ProductsConnector.instance.updateProductStatus(
  id: id,
  status: status,
).execute();
```

#### Optional Arguments
We return a builder for each query. For UpdateProductStatus, we created `UpdateProductStatusBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class UpdateProductStatusVariablesBuilder {
  ...
   UpdateProductStatusVariablesBuilder takenAt(Timestamp? t) {
   _takenAt.value = t;
   return this;
  }
  UpdateProductStatusVariablesBuilder takenById(String? t) {
   _takenById.value = t;
   return this;
  }

  ...
}
ProductsConnector.instance.updateProductStatus(
  id: id,
  status: status,
)
.takenAt(takenAt)
.takenById(takenById)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<UpdateProductStatusData, UpdateProductStatusVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await ProductsConnector.instance.updateProductStatus(
  id: id,
  status: status,
);
UpdateProductStatusData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String status = ...;

final ref = ProductsConnector.instance.updateProductStatus(
  id: id,
  status: status,
).ref();
ref.execute();
```

