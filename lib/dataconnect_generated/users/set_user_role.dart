part of 'users.dart';

class SetUserRoleVariablesBuilder {
  String id;
  String role;

  final FirebaseDataConnect _dataConnect;
  SetUserRoleVariablesBuilder(this._dataConnect, {required  this.id,required  this.role,});
  Deserializer<SetUserRoleData> dataDeserializer = (dynamic json)  => SetUserRoleData.fromJson(jsonDecode(json));
  Serializer<SetUserRoleVariables> varsSerializer = (SetUserRoleVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SetUserRoleData, SetUserRoleVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SetUserRoleData, SetUserRoleVariables> ref() {
    SetUserRoleVariables vars= SetUserRoleVariables(id: id,role: role,);
    return _dataConnect.mutation("SetUserRole", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SetUserRoleUserUpdate {
  final String id;
  SetUserRoleUserUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetUserRoleUserUpdate otherTyped = other as SetUserRoleUserUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SetUserRoleUserUpdate({
    required this.id,
  });
}

@immutable
class SetUserRoleData {
  final SetUserRoleUserUpdate? user_update;
  SetUserRoleData.fromJson(dynamic json):
  
  user_update = json['user_update'] == null ? null : SetUserRoleUserUpdate.fromJson(json['user_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetUserRoleData otherTyped = other as SetUserRoleData;
    return user_update == otherTyped.user_update;
    
  }
  @override
  int get hashCode => user_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (user_update != null) {
      json['user_update'] = user_update!.toJson();
    }
    return json;
  }

  SetUserRoleData({
    this.user_update,
  });
}

@immutable
class SetUserRoleVariables {
  final String id;
  final String role;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SetUserRoleVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  role = nativeFromJson<String>(json['role']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetUserRoleVariables otherTyped = other as SetUserRoleVariables;
    return id == otherTyped.id && 
    role == otherTyped.role;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, role.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['role'] = nativeToJson<String>(role);
    return json;
  }

  SetUserRoleVariables({
    required this.id,
    required this.role,
  });
}

