part of 'products.dart';

class UpdateProductStatusVariablesBuilder {
  String id;
  String status;
  Optional<Timestamp> _takenAt = Optional.optional((json) => json['takenAt'] = Timestamp.fromJson(json['takenAt']), defaultSerializer);
  Optional<String> _takenById = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  UpdateProductStatusVariablesBuilder takenAt(Timestamp? t) {
   _takenAt.value = t;
   return this;
  }
  UpdateProductStatusVariablesBuilder takenById(String? t) {
   _takenById.value = t;
   return this;
  }

  UpdateProductStatusVariablesBuilder(this._dataConnect, {required  this.id,required  this.status,});
  Deserializer<UpdateProductStatusData> dataDeserializer = (dynamic json)  => UpdateProductStatusData.fromJson(jsonDecode(json));
  Serializer<UpdateProductStatusVariables> varsSerializer = (UpdateProductStatusVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpdateProductStatusData, UpdateProductStatusVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpdateProductStatusData, UpdateProductStatusVariables> ref() {
    UpdateProductStatusVariables vars= UpdateProductStatusVariables(id: id,status: status,takenAt: _takenAt,takenById: _takenById,);
    return _dataConnect.mutation("UpdateProductStatus", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpdateProductStatusData {
  final int product_updateMany;
  UpdateProductStatusData.fromJson(dynamic json):
  
  product_updateMany = nativeFromJson<int>(json['product_updateMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateProductStatusData otherTyped = other as UpdateProductStatusData;
    return product_updateMany == otherTyped.product_updateMany;
    
  }
  @override
  int get hashCode => product_updateMany.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['product_updateMany'] = nativeToJson<int>(product_updateMany);
    return json;
  }

  UpdateProductStatusData({
    required this.product_updateMany,
  });
}

@immutable
class UpdateProductStatusVariables {
  final String id;
  final String status;
  late final Optional<Timestamp>takenAt;
  late final Optional<String>takenById;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpdateProductStatusVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  status = nativeFromJson<String>(json['status']) {
  
  
  
  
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

    final UpdateProductStatusVariables otherTyped = other as UpdateProductStatusVariables;
    return id == otherTyped.id && 
    status == otherTyped.status && 
    takenAt == otherTyped.takenAt && 
    takenById == otherTyped.takenById;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, status.hashCode, takenAt.hashCode, takenById.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['status'] = nativeToJson<String>(status);
    if(takenAt.state == OptionalState.set) {
      json['takenAt'] = takenAt.toJson();
    }
    if(takenById.state == OptionalState.set) {
      json['takenById'] = takenById.toJson();
    }
    return json;
  }

  UpdateProductStatusVariables({
    required this.id,
    required this.status,
    required this.takenAt,
    required this.takenById,
  });
}

