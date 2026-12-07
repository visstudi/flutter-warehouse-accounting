part of 'products.dart';

class CreateProductVariablesBuilder {
  Optional<String> _id = Optional.optional(nativeFromJson, nativeToJson);
  String name;
  Optional<String> _description = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _imageUrl = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _status = Optional.optional(nativeFromJson, nativeToJson);
  Optional<Timestamp> _takenAt = Optional.optional((json) => json['takenAt'] = Timestamp.fromJson(json['takenAt']), defaultSerializer);
  Optional<String> _takenById = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;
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

  CreateProductVariablesBuilder(this._dataConnect, {required  this.name,});
  Deserializer<CreateProductData> dataDeserializer = (dynamic json)  => CreateProductData.fromJson(jsonDecode(json));
  Serializer<CreateProductVariables> varsSerializer = (CreateProductVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateProductData, CreateProductVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateProductData, CreateProductVariables> ref() {
    CreateProductVariables vars= CreateProductVariables(id: _id,name: name,description: _description,imageUrl: _imageUrl,status: _status,takenAt: _takenAt,takenById: _takenById,);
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
  late final Optional<String>id;
  final String name;
  late final Optional<String>description;
  late final Optional<String>imageUrl;
  late final Optional<String>status;
  late final Optional<Timestamp>takenAt;
  late final Optional<String>takenById;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateProductVariables.fromJson(Map<String, dynamic> json):
  
  name = nativeFromJson<String>(json['name']) {
  
  
    id = Optional.optional(nativeFromJson, nativeToJson);
    id.value = json['id'] == null ? null : nativeFromJson<String>(json['id']);
  
  
  
    description = Optional.optional(nativeFromJson, nativeToJson);
    description.value = json['description'] == null ? null : nativeFromJson<String>(json['description']);
  
  
    imageUrl = Optional.optional(nativeFromJson, nativeToJson);
    imageUrl.value = json['imageUrl'] == null ? null : nativeFromJson<String>(json['imageUrl']);
  
  
    status = Optional.optional(nativeFromJson, nativeToJson);
    status.value = json['status'] == null ? null : nativeFromJson<String>(json['status']);
  
  
    takenAt = Optional.optional((json) => json['takenAt'] = Timestamp.fromJson(json['takenAt']), defaultSerializer);
    takenAt.value = json['takenAt'] == null ? null : Timestamp.fromJson(json['takenAt']);
  
  
    takenById = Optional.optional(nativeFromJson, nativeToJson);
    takenById.value = json['takenById'] == null ? null : nativeFromJson<String>(json['takenById']);
  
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
    imageUrl == otherTyped.imageUrl && 
    status == otherTyped.status && 
    takenAt == otherTyped.takenAt && 
    takenById == otherTyped.takenById;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, description.hashCode, imageUrl.hashCode, status.hashCode, takenAt.hashCode, takenById.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if(id.state == OptionalState.set) {
      json['id'] = id.toJson();
    }
    json['name'] = nativeToJson<String>(name);
    if(description.state == OptionalState.set) {
      json['description'] = description.toJson();
    }
    if(imageUrl.state == OptionalState.set) {
      json['imageUrl'] = imageUrl.toJson();
    }
    if(status.state == OptionalState.set) {
      json['status'] = status.toJson();
    }
    if(takenAt.state == OptionalState.set) {
      json['takenAt'] = takenAt.toJson();
    }
    if(takenById.state == OptionalState.set) {
      json['takenById'] = takenById.toJson();
    }
    return json;
  }

  CreateProductVariables({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.status,
    required this.takenAt,
    required this.takenById,
  });
}

