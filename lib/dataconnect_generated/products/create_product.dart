part of 'products.dart';

class CreateProductVariablesBuilder {
  String id;
  String name;
  Optional<String> _description = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _imageUrl = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  CreateProductVariablesBuilder description(String? t) {
   _description.value = t;
   return this;
  }
  CreateProductVariablesBuilder imageUrl(String? t) {
   _imageUrl.value = t;
   return this;
  }

  CreateProductVariablesBuilder(this._dataConnect, {required  this.id,required  this.name,});
  Deserializer<CreateProductData> dataDeserializer = (dynamic json)  => CreateProductData.fromJson(jsonDecode(json));
  Serializer<CreateProductVariables> varsSerializer = (CreateProductVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateProductData, CreateProductVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateProductData, CreateProductVariables> ref() {
    CreateProductVariables vars= CreateProductVariables(id: id,name: name,description: _description,imageUrl: _imageUrl,);
    return _dataConnect.mutation("CreateProduct", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateProductProductInsert {
  final String id;
  CreateProductProductInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateProductProductInsert otherTyped = other as CreateProductProductInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateProductProductInsert({
    required this.id,
  });
}

@immutable
class CreateProductData {
  final CreateProductProductInsert product_insert;
  CreateProductData.fromJson(dynamic json):
  
  product_insert = CreateProductProductInsert.fromJson(json['product_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateProductData otherTyped = other as CreateProductData;
    return product_insert == otherTyped.product_insert;
    
  }
  @override
  int get hashCode => product_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['product_insert'] = product_insert.toJson();
    return json;
  }

  CreateProductData({
    required this.product_insert,
  });
}

@immutable
class CreateProductVariables {
  final String id;
  final String name;
  late final Optional<String>description;
  late final Optional<String>imageUrl;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateProductVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']) {
  
  
  
  
    description = Optional.optional(nativeFromJson, nativeToJson);
    description.value = json['description'] == null ? null : nativeFromJson<String>(json['description']);
  
  
    imageUrl = Optional.optional(nativeFromJson, nativeToJson);
    imageUrl.value = json['imageUrl'] == null ? null : nativeFromJson<String>(json['imageUrl']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateProductVariables otherTyped = other as CreateProductVariables;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    description == otherTyped.description && 
    imageUrl == otherTyped.imageUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, description.hashCode, imageUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if(description.state == OptionalState.set) {
      json['description'] = description.toJson();
    }
    if(imageUrl.state == OptionalState.set) {
      json['imageUrl'] = imageUrl.toJson();
    }
    return json;
  }

  CreateProductVariables({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
  });
}

