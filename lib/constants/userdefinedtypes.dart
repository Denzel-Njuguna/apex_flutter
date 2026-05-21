class Logindata {
  final String email;
  final String password;

  Logindata({required this.email, required this.password});

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }
}

// History data
// typedef Errors = Map<String, List<String>>;

// class ValidationResult {
//   bool valid;
//   int statuscode;
//   Errors? errors;
//   String? message;
//   String? userid;
//   String usertypeid;
//   String fullname;
//   String? agencyid;

//   ValidationResult({
//     required this.valid,
//     required this.statuscode,
//     this.errors,
//     this.message,
//     this.userid,
//     required this.usertypeid,
//     required this.fullname,
//     this.agencyid,
//   });

//   // JSON serialization
//   factory ValidationResult.fromJson(Map<String, dynamic> json) {
//     return ValidationResult(
//       valid: json['valid'] as bool,
//       statuscode: json['statuscode'] as int,
//       errors: json['errors'] != null
//           ? (json['errors'] as Map<String, dynamic>).map(
//               (key, value) => MapEntry(key, List<String>.from(value as List)),
//             )
//           : null,
//       message: json['message'] as String?,
//       userid: json['userid'] as String?,
//       usertypeid: json['usertypeid'] as String,
//       fullname: json['fullname'] as String,
//       agencyid: json['agencyid'] as String?,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'valid': valid,
//       'statuscode': statuscode,
//       'errors': errors?.map((key, value) => MapEntry(key, value)),
//       'message': message,
//       'userid': userid,
//       'usertypeid': usertypeid,
//       'fullname': fullname,
//       'agencyid': agencyid,
//     };
//   }
// }
// class Apptoken {
//   final String? accesstoken;
//   final String? refreshtoken;

//   Apptoken({this.accesstoken, this.refreshtoken});
// }

class Transaction {
  bool valid;
  String? tenantname;
  String? unitname;
  String? buildingname;
  DateTime? transactiondate;
  DateTime? period;
  String? transactionref;
  String? receiptnumber;
  String? amount;
  String? payor;

  Transaction({
    required this.valid,
    this.tenantname,
    this.unitname,
    this.buildingname,
    this.transactiondate,
    this.period,
    this.transactionref,
    this.receiptnumber,
    this.amount,
    this.payor,
  });

  // JSON serialization
  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      valid: json['valid'] as bool,
      tenantname: json['tenantname'] as String?,
      unitname: json['unitname'] as String?,
      buildingname: json['buildingname'] as String?,
      transactiondate: json['transactiondate'] != null
          ? DateTime.parse(json['transactiondate'] as String)
          : null,
      period: json['period'] != null
          ? DateTime.parse(json['period'] as String)
          : null,
      transactionref: json['transactionref'] as String?,
      receiptnumber: json['receiptnumber'] as String?,
      amount: json['amount'] as String?,
      payor: json['payor'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'valid': valid,
      'tenantname': tenantname,
      'unitname': unitname,
      'buildingname': buildingname,
      'transactiondate': transactiondate?.toIso8601String(),
      'period': period?.toIso8601String(),
      'transactionref': transactionref,
      'receiptnumber': receiptnumber,
      'amount': amount,
      'payor': payor,
    };
  }
}

class TenantView {
  String? accesstoken;
  String? refreshtoken;
  String? username;
  String? unitnumber;
  String? buidlingname; // Note: Typo in original (buidlingname vs buildingname)

  TenantView({
    this.unitnumber,
    this.buidlingname,
    this.username,
    this.refreshtoken,
    this.accesstoken,
  });

  // JSON serialization
  factory TenantView.fromJson(Map<String, dynamic> json) {
    return TenantView(
      accesstoken: json['accesstoken'] as String,
      refreshtoken: json['refreshtoken'] as String,
      username: json['username'] as String?,
      unitnumber: json['unitnumber'] as String?,
      buidlingname: json['buidlingname'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accesstoken': accesstoken,
      'refreshtoken': refreshtoken,
      'unitnumber': unitnumber,
      'buidlingname': buidlingname,
      'username': username,
    };
  }
}

class TenantCombinedResponse {
  bool valid;
  int statuscode;
  String errors;
  TenantView unitdata;
  List<Transaction> transactions;

  TenantCombinedResponse({
    required this.valid,
    required this.statuscode,
    required this.errors,
    required this.unitdata,
    required this.transactions,
  });

  // JSON serialization
  factory TenantCombinedResponse.fromJson(Map<String, dynamic> json) {
    return TenantCombinedResponse(
      valid: json['valid'] as bool,
      statuscode: json['statuscode'] as int,
      errors: json['errors'] as String,
      unitdata: TenantView.fromJson(json['unitdata'] as Map<String, dynamic>),
      transactions: (json['transactions'] as List)
          .map((item) => Transaction.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'valid': valid,
      'statuscode': statuscode,
      'errors': errors,
      'unitdata': unitdata.toJson(),
      'transactions': transactions.map((t) => t.toJson()).toList(),
    };
  }
}

class TenantLoginResponse {
  TenantCombinedResponse unitdata;

  TenantLoginResponse({required this.unitdata});

  // JSON serialization
  factory TenantLoginResponse.fromJson(Map<String, dynamic> json) {
    return TenantLoginResponse(
      unitdata: TenantCombinedResponse.fromJson(
        json['unitdata'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'userdata': userdata.toJson(),
      'unitdata': unitdata.toJson(),
    };
  }
}

// CORRECTED Sealed Class syntax
sealed class ApiResponse<T> {}

class ApiSuccess<T> extends ApiResponse<T> {
  final T data;
  ApiSuccess(this.data);
}

class ApiError<T> extends ApiResponse<T> {
  final String message;
  ApiError(this.message);
}

// Reset password classes
class ResetPassword {
  final String temppassword;
  final String newpassword;

  ResetPassword({required this.temppassword, required this.newpassword});

  factory ResetPassword.fromJson(Map<String, dynamic> json) {
    return ResetPassword(
      temppassword: json['temppassword'] ?? '',
      newpassword: json['newpassword'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'temppassword': temppassword, 'newpassword': newpassword};
  }
}

class ResetPasswordResponse {
  final bool valid;
  final String message;
  final TenantLoginResponse loginresponse;

  ResetPasswordResponse({
    required this.valid,
    required this.message,
    required this.loginresponse,
  });

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ResetPasswordResponse(
      valid: json['valid'] ?? false,
      message: json['message'] ?? '',
      loginresponse: TenantLoginResponse.fromJson(json['loginresponse'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'valid': valid,
      'message': message,
      'loginresponse': loginresponse.toJson(), // Fixed key name
    };
  }
}
