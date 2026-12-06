part of 'users.dart';

class CreateProfileVariablesBuilder {
  String name;

  final FirebaseDataConnect _dataConnect;
  CreateProfileVariablesBuilder(this._dataConnect, {required  this.name,});
  Deserializer<CreateProfileData> dataDeserializer = (dynamic json)  => CreateProfileData.fromJson(jsonDecode(json));
  Serializer<CreateProfileVariables> varsSerializer = (CreateProfileVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateProfileData, CreateProfileVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateProfileData, CreateProfileVariables> ref() {
    CreateProfileVariables vars= CreateProfileVariables(name: name,);
    return _dataConnect.mutation("CreateProfile", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateProfileUserInsert {
  final String id;
  CreateProfileUserInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateProfileUserInsert otherTyped = other as CreateProfileUserInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateProfileUserInsert({
    required this.id,
  });
}

@immutable
class CreateProfileData {
  final CreateProfileUserInsert user_insert;
  CreateProfileData.fromJson(dynamic json):
  
  user_insert = CreateProfileUserInsert.fromJson(json['user_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateProfileData otherTyped = other as CreateProfileData;
    return user_insert == otherTyped.user_insert;
    
  }
  @override
  int get hashCode => user_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user_insert'] = user_insert.toJson();
    return json;
  }

  CreateProfileData({
    required this.user_insert,
  });
}

@immutable
class CreateProfileVariables {
  final String name;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateProfileVariables.fromJson(Map<String, dynamic> json):
  
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateProfileVariables otherTyped = other as CreateProfileVariables;
    return name == otherTyped.name;
    
  }
  @override
  int get hashCode => name.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  CreateProfileVariables({
    required this.name,
  });
}

