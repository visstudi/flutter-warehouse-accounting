part of 'products.dart';

class GetProductVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  GetProductVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<GetProductData> dataDeserializer = (dynamic json)  => GetProductData.fromJson(jsonDecode(json));
  Serializer<GetProductVariables> varsSerializer = (GetProductVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetProductData, GetProductVariables>> execute() {
    return ref().execute();
  }

  QueryRef<GetProductData, GetProductVariables> ref() {
    GetProductVariables vars= GetProductVariables(id: id,);
    return _dataConnect.query("GetProduct", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetProductProduct {
  final String id;
  final String? name;
  final String? description;
  final String? imageUrl;
  final String? status;
  final Timestamp? takenAt;
  final GetProductProductTakenBy? takenBy;
  GetProductProduct.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = json['name'] == null ? null : nativeFromJson<String>(json['name']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  imageUrl = json['imageUrl'] == null ? null : nativeFromJson<String>(json['imageUrl']),
  status = json['status'] == null ? null : nativeFromJson<String>(json['status']),
  takenAt = json['takenAt'] == null ? null : Timestamp.fromJson(json['takenAt']),
  takenBy = json['takenBy'] == null ? null : GetProductProductTakenBy.fromJson(json['takenBy']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetProductProduct otherTyped = other as GetProductProduct;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    description == otherTyped.description && 
    imageUrl == otherTyped.imageUrl && 
    status == otherTyped.status && 
    takenAt == otherTyped.takenAt && 
    takenBy == otherTyped.takenBy;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, description.hashCode, imageUrl.hashCode, status.hashCode, takenAt.hashCode, takenBy.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    if (name != null) {
      json['name'] = nativeToJson<String?>(name);
    }
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    if (imageUrl != null) {
      json['imageUrl'] = nativeToJson<String?>(imageUrl);
    }
    if (status != null) {
      json['status'] = nativeToJson<String?>(status);
    }
    if (takenAt != null) {
      json['takenAt'] = takenAt!.toJson();
    }
    if (takenBy != null) {
      json['takenBy'] = takenBy!.toJson();
    }
    return json;
  }

  GetProductProduct({
    required this.id,
    this.name,
    this.description,
    this.imageUrl,
    this.status,
    this.takenAt,
    this.takenBy,
  });
}

@immutable
class GetProductProductTakenBy {
  final String id;
  final String? name;
  GetProductProductTakenBy.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = json['name'] == null ? null : nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetProductProductTakenBy otherTyped = other as GetProductProductTakenBy;
    return id == otherTyped.id && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    if (name != null) {
      json['name'] = nativeToJson<String?>(name);
    }
    return json;
  }

  GetProductProductTakenBy({
    required this.id,
    this.name,
  });
}

@immutable
class GetProductData {
  final GetProductProduct? product;
  GetProductData.fromJson(dynamic json):
  
  product = json['product'] == null ? null : GetProductProduct.fromJson(json['product']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetProductData otherTyped = other as GetProductData;
    return product == otherTyped.product;
    
  }
  @override
  int get hashCode => product.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (product != null) {
      json['product'] = product!.toJson();
    }
    return json;
  }

  GetProductData({
    this.product,
  });
}

@immutable
class GetProductVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetProductVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetProductVariables otherTyped = other as GetProductVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  GetProductVariables({
    required this.id,
  });
}

