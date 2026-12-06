part of 'products.dart';

class ListProductsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListProductsVariablesBuilder(this._dataConnect, );
  Deserializer<ListProductsData> dataDeserializer = (dynamic json)  => ListProductsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListProductsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListProductsData, void> ref() {
    
    return _dataConnect.query("ListProducts", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListProductsProducts {
  final String id;
  final String? name;
  final String? description;
  final String? imageUrl;
  final String? status;
  final Timestamp? takenAt;
  final ListProductsProductsTakenBy? takenBy;
  ListProductsProducts.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = json['name'] == null ? null : nativeFromJson<String>(json['name']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  imageUrl = json['imageUrl'] == null ? null : nativeFromJson<String>(json['imageUrl']),
  status = json['status'] == null ? null : nativeFromJson<String>(json['status']),
  takenAt = json['takenAt'] == null ? null : Timestamp.fromJson(json['takenAt']),
  takenBy = json['takenBy'] == null ? null : ListProductsProductsTakenBy.fromJson(json['takenBy']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListProductsProducts otherTyped = other as ListProductsProducts;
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

  ListProductsProducts({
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
class ListProductsProductsTakenBy {
  final String id;
  final String? name;
  ListProductsProductsTakenBy.fromJson(dynamic json):
  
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

    final ListProductsProductsTakenBy otherTyped = other as ListProductsProductsTakenBy;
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

  ListProductsProductsTakenBy({
    required this.id,
    this.name,
  });
}

@immutable
class ListProductsData {
  final List<ListProductsProducts> products;
  ListProductsData.fromJson(dynamic json):
  
  products = (json['products'] as List<dynamic>)
        .map((e) => ListProductsProducts.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListProductsData otherTyped = other as ListProductsData;
    return products == otherTyped.products;
    
  }
  @override
  int get hashCode => products.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['products'] = products.map((e) => e.toJson()).toList();
    return json;
  }

  ListProductsData({
    required this.products,
  });
}

