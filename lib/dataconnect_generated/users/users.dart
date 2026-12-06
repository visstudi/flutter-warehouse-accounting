library users_connector;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_profile.dart';

part 'set_user_role.dart';

part 'get_my_profile.dart';







class UsersConnector {
  
  
  CreateProfileVariablesBuilder createProfile ({required String name, }) {
    return CreateProfileVariablesBuilder(dataConnect, name: name,);
  }
  
  
  SetUserRoleVariablesBuilder setUserRole ({required String id, required String role, }) {
    return SetUserRoleVariablesBuilder(dataConnect, id: id,role: role,);
  }
  
  
  GetMyProfileVariablesBuilder getMyProfile () {
    return GetMyProfileVariablesBuilder(dataConnect, );
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'europe-central2',
    'users',
    'sandboxapp1',
  );

  UsersConnector({required this.dataConnect});
  static UsersConnector get instance {
    
    return UsersConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
