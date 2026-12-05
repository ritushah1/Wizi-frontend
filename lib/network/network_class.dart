part of 'network.dart';

class Network {
  // Singleton pattern
  static final Network _instance = Network._internal();
  factory Network() => _instance;
  Network._internal();

  static Map<String, dynamic> timeoutResponse = {
    "status": sessionTimeout,
  };

  static const int invalidPermissionAccess = 403;
  static String currentPermission = '';

  void setCurrentMenuPermission(String permission) {
    Network.currentPermission = permission;
  }

  void clearCurrentMenuPermission() {
    Network.currentPermission = '';
  }

  static Future<Map<String, String>> getCommonHeaders({
    String? passedCurrentPermission,
    bool includeApiKey = false,
    String? customToken,
  }) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String token = customToken ?? prefs.getString("auth_token") ?? '';
    final Map<String, String> headers = {
      'x-permission-name': passedCurrentPermission ?? currentPermission,
      HttpHeaders.contentTypeHeader: 'application/json',
      'x-client-type': 'mobile',
    };
    if (token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }
    if (includeApiKey) {
      headers['x-api-key'] = getXApiKey();
    }
    return headers;
  }

  // ---------------------------------------------------------------------------
  // Private HTTP helpers — always use a fresh client to avoid stale sockets
  // on 4G / network-switch scenarios. The global http.get/post/put/delete
  // functions reuse a shared connection pool that goes dead after a network
  // change; these helpers guarantee a clean connection on every call.
  // ---------------------------------------------------------------------------

  static Future<http.Response> _get(
    Uri uri, {
    Map<String, String>? headers,
    Duration timeout = const Duration(seconds: 60),
  }) async {
    final client = http.Client();
    try {
      return await client.get(uri, headers: headers).timeout(timeout);
    } finally {
      client.close();
    }
  }

  static Future<http.Response> _post(
    Uri uri, {
    Map<String, String>? headers,
    Object? body,
    Duration timeout = const Duration(seconds: 60),
  }) async {
    final client = http.Client();
    try {
      return await client.post(uri, headers: headers, body: body).timeout(timeout);
    } finally {
      client.close();
    }
  }

  static Future<http.Response> _put(
    Uri uri, {
    Map<String, String>? headers,
    Object? body,
    Duration timeout = const Duration(seconds: 90),
  }) async {
    final client = http.Client();
    try {
      return await client.put(uri, headers: headers, body: body).timeout(timeout);
    } finally {
      client.close();
    }
  }

  static Future<http.Response> _delete(
    Uri uri, {
    Map<String, String>? headers,
    Object? body,
    Duration timeout = const Duration(seconds: 90),
  }) async {
    final client = http.Client();
    try {
      return await client.delete(uri, headers: headers, body: body).timeout(timeout);
    } finally {
      client.close();
    }
  }

  // ---------------------------------------------------------------------------

  /// Applies the common headers (Authorization, x-permission-name) directly
  /// to an [http.MultipartRequest]. Use this instead of manually setting
  /// `request.headers['Authorization']` in each multipart method.
  static Future<void> applyCommonHeaders(
    http.MultipartRequest request, {
    String? passedCurrentPermission,
    String? customToken,
    bool includeApiKey = false,
  }) async {
    final headers = await getCommonHeaders(
      passedCurrentPermission: passedCurrentPermission,
      customToken: customToken,
      includeApiKey: includeApiKey,
    );
    // MultipartRequest does not include Content-Type (set automatically for multipart)
    headers.remove(HttpHeaders.contentTypeHeader);
    request.headers.addAll(headers);
  }

  /* get

   await Network.getRequest<BaseModel>(
   url: url,
   fromJson: (json) => BaseModel.fromJson(json),
   ).

   */

  /* post
 await Network.postRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
      ).

 */
  static Future<T> getRequest<T>(
      {required String url,
      required T Function(Map<String, dynamic>) fromJson,
      Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
      String? passedCurrentPermission}) async {
    try {
      final response = await http
          .get(
            Uri.parse(url),
            headers: await getCommonHeaders(passedCurrentPermission: passedCurrentPermission),
          )
          .timeout(const Duration(seconds: 60));

      // Centralized handler for 401/403
      ApiResponseHandler.handleResponse(response, url: url);

      if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
        return fromJson(json.decode(response.body));
      } else if (response.statusCode == sessionTimeout) {
        return fromJson(timeoutResponse);
      } else {
        throw Exception(AppColors.baseError);
      }
    } on HandshakeException catch (e) {
      debugPrint("HandshakeException: $e");
      throw Exception(AppColors.serverError);
    } on SocketException catch (e) {
      debugPrint("SocketException: $e");
      throw Exception(AppColors.serverError);
    } on TimeoutException catch (e) {
      debugPrint("TimeoutException: $e");
      throw Exception(AppColors.connectError);
    } catch (e) {
      debugPrint("Unknown error: $e");
      throw Exception(AppColors.baseError);
    }
  }

  static Future<T> getDeleteRequest<T>(
      {required String url,
      required T Function(Map<String, dynamic>) fromJson,
      Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
      String? passedCurrentPermission}) async {
    final response = await http
        .delete(
          Uri.parse(url),
          headers: await getCommonHeaders(passedCurrentPermission: passedCurrentPermission),
        )
        .timeout(const Duration(seconds: 90));

    // Centralized handler for 401/403
    ApiResponseHandler.handleResponse(response, url: url);

    if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
      return fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

/* post
 await Network.postRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
      ).

 */
  static Future<T> postRequest<T>(
      {required String url,
      required String body,
      required T Function(Map<String, dynamic>) fromJson,
      Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
      String? passedCurrentPermission}) async {
    try {
      final response = await http
          .post(
            Uri.parse(url),
            body: body,
            headers: await getCommonHeaders(passedCurrentPermission: passedCurrentPermission),
          )
          .timeout(const Duration(seconds: 60));

      // Centralized handler for 401/403
      ApiResponseHandler.handleResponse(response, url: url);

      if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
        return fromJson(json.decode(response.body));
      } else if (response.statusCode == sessionTimeout) {
        return fromJson(timeoutResponse);
      } else {
        throw Exception(AppColors.baseError);
      }
    } on HandshakeException catch (e) {
      debugPrint("HandshakeException: $e");
      throw Exception(AppColors.serverError);
    } on SocketException catch (e) {
      debugPrint("SocketException: $e");
      throw Exception(AppColors.serverError);
    } on TimeoutException catch (e) {
      debugPrint("TimeoutException: $e");
      throw Exception(AppColors.connectError);
    } catch (e) {
      debugPrint("Unknown error: $e");
      throw Exception(AppColors.baseError);
    }
  }

  static Future<T> putRequest<T>(
      {required String url,
      required String body,
      required T Function(Map<String, dynamic>) fromJson,
      Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
      String? passedCurrentPermission}) async {
    final response = await http
        .put(
          Uri.parse(url),
          body: body,
          headers: await getCommonHeaders(passedCurrentPermission: passedCurrentPermission),
        )
        .timeout(const Duration(seconds: 90));

    // Centralized handler for 401/403
    ApiResponseHandler.handleResponse(response, url: url);

    if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
      return fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  static Future<T> putRequestWithOtherStatus<T>(
      {required String url,
      required String body,
      required T Function(Map<String, dynamic>) fromJson,
      Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
      String? passedCurrentPermission}) async {
    final response = await http
        .put(
          Uri.parse(url),
          body: body,
          headers: await getCommonHeaders(passedCurrentPermission: passedCurrentPermission),
        )
        .timeout(const Duration(seconds: 90));

    // Centralized handler for 401/403
    ApiResponseHandler.handleResponse(response, url: url);

    if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
      return fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  static Future<T> postRequestWithOtherStatus<T>(
      {required String url,
      required String body,
      required T Function(Map<String, dynamic>) fromJson,
      Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
      String? passedCurrentPermission}) async {
    final response = await http
        .post(
          Uri.parse(url),
          body: body,
          headers: await getCommonHeaders(passedCurrentPermission: passedCurrentPermission),
        )
        .timeout(const Duration(seconds: 90));

    // Centralized handler for 401/403
    ApiResponseHandler.handleResponse(response, url: url);

    if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
      return fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  static Future<T> deletePostRequest<T>(
      {required String url,
      required String body,
      required T Function(Map<String, dynamic>) fromJson,
      Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
      String? passedCurrentPermission}) async {
    final response = await http
        .delete(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    // Centralized handler for 401/403
    ApiResponseHandler.handleResponse(response, url: url);

    if (response.statusCode == 200) {
      return fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  static Future<T> getRequestMehta<T>({
    required String url,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
  }) async {
    try {
      final response = await Network._get(
        Uri.parse(url),
        headers: {
          'x-permission-name': currentPermission,
          HttpHeaders.contentTypeHeader: 'application/json',
          'x-api-key': getXApiKey(),
        },
      ).timeout(const Duration(seconds: 60));

      ApiResponseHandler.handleResponse(response, url: url);

      if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
        return fromJson(json.decode(response.body));
      } else if (response.statusCode == sessionTimeout) {
        return fromJson(timeoutResponse);
      } else {
        throw Exception(AppColors.baseError);
      }
    } on HandshakeException catch (e) {
      debugPrint("HandshakeException: $e");
      throw Exception(AppColors.serverError);
    } on SocketException catch (e) {
      debugPrint("SocketException: $e");
      throw Exception(AppColors.serverError);
    } on TimeoutException catch (e) {
      debugPrint("TimeoutException: $e");
      throw Exception(AppColors.connectError);
    } catch (e) {
      debugPrint("Unknown error: $e");
      throw Exception(AppColors.baseError);
    }
  }

  static Future<T> postRequestMehta<T>({
    required String url,
    required String body,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
  }) async {
    try {
      final response = await Network._post(
        Uri.parse(url),
        body: body,
        headers: {
          'x-permission-name': currentPermission,
          HttpHeaders.contentTypeHeader: 'application/json',
          'x-api-key': getXApiKey(),
        },
      ).timeout(const Duration(seconds: 60));

      ApiResponseHandler.handleResponse(response, url: url);

      if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
        return fromJson(json.decode(response.body));
      } else if (response.statusCode == sessionTimeout) {
        return fromJson(timeoutResponse);
      } else {
        throw Exception(AppColors.baseError);
      }
    } on HandshakeException catch (e) {
      debugPrint("HandshakeException: $e");
      throw Exception(AppColors.serverError);
    } on SocketException catch (e) {
      debugPrint("SocketException: $e");
      throw Exception(AppColors.serverError);
    } on TimeoutException catch (e) {
      debugPrint("TimeoutException: $e");
      throw Exception(AppColors.connectError);
    } catch (e) {
      debugPrint("Unknown error: $e");
      throw Exception(AppColors.baseError);
    }
  }

  static Future<T> putRequestMehta<T>({
    required String url,
    required String body,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
  }) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders(includeApiKey: true))
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);

    if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
      return fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  Future<void> _addFile(
    http.MultipartRequest request,
    dynamic fileInput,
    String? filename, {
    String fieldName = 'document',
  }) async {
    try {
      if (fileInput == null || fileInput == "") return;

      String path = "";

      if (fileInput is List && fileInput.isNotEmpty) {
        path = fileInput[0].path.toString();
      } else if (fileInput is File) {
        path = fileInput.path;
      } else if (fileInput?.path != null) {
        path = fileInput.path.toString();
      }

      if (path.isEmpty) return;

      String mimeType = getMimeType(path);
      final fileBytes = File(path).readAsBytesSync();

      request.files.add(
        http.MultipartFile.fromBytes(
          fieldName,
          fileBytes,
          filename: (filename ?? path).split("/").last,
          contentType: MediaType.parse(mimeType),
        ),
      );

      debugPrint("File added successfully: $path");
    } catch (e, stack) {
      debugPrint("Error inside addFile()");
      debugPrint("fileInput: $fileInput");
      debugPrint("filename: $filename");
      debugPrint("Error: $e");
      debugPrint("StackTrace: $stack");
      rethrow;
    }
  }

  Future<LogInModel> logIn(String url, String body) async {
    final response = await Network._post(Uri.parse(url), body: body, headers: {
      'x-permission-name': currentPermission,
      HttpHeaders.contentTypeHeader: "application/json",
      'x-client-type': 'mobile',
    }).timeout(const Duration(seconds: 90));

    if (response.statusCode == 200) {
      debugPrint("log in data: ${response.body}");
      return LogInModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to get Log In response');
    }
  }

  Future<LogInModel> multiUserLogin(String url, String body, String token) async {
    final response = await Network._post(Uri.parse(url), body: body, headers: {
      'x-permission-name': currentPermission,
      HttpHeaders.contentTypeHeader: "application/json",
      HttpHeaders.authorizationHeader: 'Bearer $token',
      'x-client-type': 'mobile',
    }).timeout(const Duration(seconds: 90));

    if (response.statusCode == 200) {
      debugPrint("multiUserLogin response: ${response.body}");
      return LogInModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to get multiUserLogin response');
    }
  }

  Future<BaseModel> sendForgotTwoFactorAuthOtp(String url, String body, String token) async {
    final response = await Network._post(Uri.parse(url), body: body, headers: {
      'x-permission-name': currentPermission,
      HttpHeaders.contentTypeHeader: "application/json",
      HttpHeaders.authorizationHeader: 'Bearer $token',
      'x-client-type': 'mobile',
    }).timeout(const Duration(seconds: 90));

    if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
      debugPrint("sendForgotTwoFactorAuthOtp response: ${response.body}");
      return BaseModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to send TFA OTP');
    }
  }

  Future<LogInModel> mobileLoginTwoFactorAuth(String url, String body, String token) async {
    final response = await Network._post(Uri.parse(url), body: body, headers: {
      'x-permission-name': currentPermission,
      HttpHeaders.contentTypeHeader: "application/json",
      HttpHeaders.authorizationHeader: 'Bearer $token',
      'x-client-type': 'mobile',
    }).timeout(const Duration(seconds: 90));

    if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
      debugPrint("mobileLoginTwoFactorAuth response: ${response.body}");
      return LogInModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to verify TFA OTP');
    }
  }

  Future<GetProfileModel> getProfileDetails({required String url}) async {
    return getRequest<GetProfileModel>(
        url: url, fromJson: (json) => GetProfileModel.fromJson(json), passedCurrentPermission: "");
  }

  Future<InvestmentDecData> getInvestmentAttachmentsData({required String url}) async {
    return getRequest<InvestmentDecData>(
      url: url,
      fromJson: (json) => InvestmentDecData.fromJson(json),
    );
  }

  String getMimeType(String path) {
    String ext = path.split('.').last.toLowerCase();

    switch (ext) {
      case "pdf":
        return 'application/pdf';
      case "jpeg":
      case "jpg":
        return 'image/jpeg';
      case "png":
        return 'image/png';
      case "webp":
        return 'image/webp';
      case "gif":
        return 'image/gif';
      case "heic":
        return 'image/heic';
      case "heif":
        return 'image/heif';
      case "svg":
        return 'image/svg+xml';
      case "doc":
        return 'application/msword';
      case "docx":
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      case "xls":
        return 'application/vnd.ms-excel';
      case "xlsx":
        return 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
      case "csv":
        return 'text/csv';
      case "txt":
        return 'text/plain';
      case "zip":
        return 'application/zip';
      default:
        return 'application/octet-stream';
    }
  }

  punchInPunchOut(
    String url,
    String direction,
    BuildContext context,
    bool newpunchin,
    var image,
    String remarks,
    String? attachmentFileName,
    var attachment,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userid') ?? '';
    bool serviceEnabled;

    var connectivityResult = await checkConnectivity();
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    var ipv4 = 'unknown';

    var image64;

    if (image != '' && image != null) {
      image64 = base64Encode(image.readAsBytesSync());
    } else {
      image64 = '';
    }
    var attachment64;

    if (attachment != null && attachment != '') {
      String mimeType = getMimeType(attachment.path);

      attachment64 = 'data:$mimeType;base64,${base64Encode(attachment.readAsBytesSync())}';
    } else {
      attachment64 = '';
    }
    if (connectivityResult) {
      if (serviceEnabled) {
        final myProvider = Provider.of<HomeScreenProvider>(context, listen: false);
        Position? position = myProvider.currentPosition;
        if (position == null) {
          // NOTE: getLastKnownPosition() warm-up removed — it reads the FLP cache
          // and can cause Android to serve a stale cached location as a fresh fix.
          await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.best,
          ).timeout(const Duration(seconds: 80)).then((value) {
            position = value;
          });
        }
        var lat = position!.latitude.toString();
        var long = position!.longitude.toString();
        var doubleLat = double.parse(lat);
        var doubleLong = double.parse(long);
        double? accuracy = position?.accuracy != null ? double.parse(position!.accuracy.toStringAsFixed(1)) : null;
        // assert(doubleLat is double);
        // assert(doubleLong is double);

        //-----Added for battery ,wifi etc details--
        var batteryLevel = await getBatteryPercentLevel();
        var deviceName = await getDeviceName();
        String gps;
        serviceEnabled = await Geolocator.isLocationServiceEnabled();

        if (!serviceEnabled) {
          gps = "off";
        } else {
          gps = "on";
        }

        var wifiStatus = await checkWifiOrMobileDataStatus() ? "on" : "off";
        var address = await getAddressFromLatLong(doubleLat, doubleLong);

        Map requestBody = {
          "userMasterID": userId.toString(),
          "direction": direction.toString(),
          "newpunchin": newpunchin,
          "attendnaceFrom": "mobile",
          "longitude": long.toString(),
          "latitude": lat.toString(),
          "address": address,
          "createBy": userId.toString(),
          "createByIp": ipv4.toString(),
          "photo": image64.toString(),
          "attachment": attachment64.toString(),
          "attachmentFileName": attachmentFileName,
          "battery": batteryLevel,
          "gps": gps,
          "wifi": wifiStatus,
          "mobilename": deviceName
        };
        if (remarks.toString().trim().isNotEmpty) {
          requestBody["remarks"] = remarks;
        }
        try {
          final response = await http
              .post(Uri.parse(url), body: jsonEncode(requestBody), headers: await getCommonHeaders())
              .timeout(const Duration(seconds: 100));

          ApiResponseHandler.handleResponse(response, url: url);
          return response;
        } on TimeoutException {
          customToast('Please Try again');
          return null;
        }
      } else {
        customToast('Please enable your GPS');
      }
    } else {
      customToast('Please enable your internet service');
    }
  }

  Future<MasterMenuPermissionModel> getMasterMenuPermission(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MasterMenuPermissionModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MasterMenuPermissionModel.fromJson(timeoutResponse);
    } else {
      throw Exception('Failed to get child menu permissions');
    }
  }

  Future<BaseModel> postBaseApiCall(String url, String body, {String? sendCurrentPermission}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<BaseModel> putBaseApiCall(String url, String body) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200 || response.statusCode == 400 || response.statusCode == 500) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<BaseModel> getBaseApiCall(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);

    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response.");
    }
  }

  Future<BaseModel> deleteBaseApiCall(String url) async {
    final response =
        await Network._delete(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);

    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response.");
    }
  }

  Future<List<cu.CountryMaster>> getCountries(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return List.from(json.decode(response.body)['data']).map((e) => cu.CountryMaster.fromJson(e)).toList();
    } else {
      throw Exception('Failed to get country response');
    }
  }

  Future<BaseModel> profileUpdateProfilePage({
    required String url,
    required var filename,
    required var attachment,
    required extension,
    required String userMasterID,
    required String firstName,
    required String middleName,
    required String lastName,
    required String otherContactNumber,
    required String userNumberCountryMasterID,
    required String displayName,
    required String userNumber,
    required String gender,
    required String maratialStatus,
    required String physicalDisability,
    required String email,
    required bool removeFace,
    required bool fromCamera,
    required String isPhotoLock,
    required String officialEmail,
    required String cugNumber,
    required String? userNamePrefix,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'photo');
    }

    await applyCommonHeaders(request);
    request.fields['userMasterID'] = userMasterID;
    request.fields['firstName'] = firstName;
    request.fields['middleName'] = middleName;
    request.fields['lastName'] = lastName;
    request.fields['otherContactNumber'] = otherContactNumber;
    request.fields['userNumberCountryMasterID'] = userNumberCountryMasterID;
    request.fields['displayName'] = displayName;
    request.fields['userNumber'] = userNumber;
    request.fields['gender'] = gender;
    request.fields['maratialStatus'] = maratialStatus;
    request.fields['physicalDisability'] = physicalDisability;
    request.fields['email'] = email;
    request.fields['officalEmail'] = officialEmail;
    request.fields['cugNumber'] = cugNumber;
    request.fields['isPhotoLock'] = isPhotoLock;
    if (userNamePrefix != null) {
      request.fields['userNamePrefix'] = userNamePrefix;
    }
    if (removeFace) request.fields['removeFace'] = 'true';

    var response = await request.send();

    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);

    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting TicketUpdatesModel ");
    }
  }

  Future<BaseModel> addLeave(
      {required String url, required List<LeaveListDataModel> leaveList, required bool fromAttendance}) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    await applyCommonHeaders(request);
    int i = 0;
    leaveList.forEach((element) async {
      if (element.attachment == null || element.attachment == "") {
      } else {
        await _addFile(request, element.attachment, element.attachmentName, fieldName: 'attachment');
      }

      request.fields['DayType$i'] = element.dayType!;
      request.fields['FromDate$i'] = element.fromDate!;
      request.fields['LeaveDays$i'] = element.leaveDays.toString();
      request.fields['LeaveTranId$i'] = element.leaveTranId.toString();
      request.fields['leaveID$i'] = element.leaveId.toString();
      request.fields['Remark$i'] = element.remark!;
      request.fields['ToDate$i'] = element.toDate!;
      request.fields['companyMasterID$i'] = element.compId.toString();
      request.fields['createBy$i'] = element.createBy!;
      request.fields['createByIp$i'] = element.createByIp!;
      // request.fields['status$i'] = element.status.toString();
      request.fields['userMasterID$i'] = element.userId!;
      if (fromAttendance) {
        request.fields['leaveFrom$i'] = 'employee';
      } else {
        request.fields['leaveFrom$i'] = 'manual';
      }
      request.fields['isattachment$i'] = element.attachment == null || element.attachment == "" ? 'no' : 'yes';
      i++;
    });
    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);

    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data");
    }
  }

  Future<BaseModel> updateLeave({
    required String url,
    required String UserLeaveApplicationID,
    required String DayType,
    required String FromDate,
    required String LeaveDays,
    required String LeaveTranId,
    required String LeaveId,
    required String Remark,
    required String ToDate,
    required String companyId,
    required String userid,
    required attachment,
    required var attachmentName,
    required bool? attachmentFromCamera,
    required int? removeFile,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    await applyCommonHeaders(request);
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, attachmentName, fieldName: 'attachment');
    }

    request.fields['UserLeaveApplicationID'] = UserLeaveApplicationID;
    request.fields['LeaveTranId'] = LeaveTranId;
    request.fields['leaveID'] = LeaveId;
    request.fields['userMasterID'] = userid;
    request.fields['FromDate'] = FromDate;
    request.fields['ToDate'] = ToDate;
    request.fields['companyMasterID'] = companyId;
    request.fields['LeaveDays'] = LeaveDays;
    request.fields['Remark'] = Remark;
    request.fields['DayType'] = DayType;
    request.fields['Authorization'] = '0';
    request.fields['createByIp'] = '';
    // request.fields['status$i'] = element.status.toString();
    request.fields['removeFile'] = removeFile.toString();

    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);

    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data");
    }
  }

  Future<BaseModel> addManualLeave({
    required String url,
    required List<ManualLeaveListDataModel> leaveList,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    await applyCommonHeaders(request);
    int i = 0;
    leaveList.forEach((element) async {
      if (element.attachment == null || element.attachment == "") {
      } else {
        await _addFile(request, element.attachment, element.attachmentName, fieldName: 'attachment');
      }

      request.fields['DayType$i'] = element.dayType!;
      request.fields['FromDate$i'] = element.fromDate!;
      request.fields['LeaveDays$i'] = element.leaveDays.toString();
      request.fields['LeaveTranId$i'] = element.leaveTranId.toString();
      request.fields['leaveID$i'] = element.leaveId.toString();
      request.fields['Remark$i'] = element.remark!;
      request.fields['ToDate$i'] = element.toDate!;
      request.fields['companyMasterID$i'] = element.compId.toString();
      request.fields['createBy$i'] = element.createBy!;
      request.fields['createByIp$i'] = element.createByIp!;
      // request.fields['status$i'] = element.status.toString();
      request.fields['userMasterID$i'] = element.userId!;
      request.fields['leaveFrom$i'] = 'manual';
      request.fields['isattachment$i'] = element.attachment == null || element.attachment == "" ? 'no' : 'yes';
      i++;
    });

    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);

    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data");
    }
  }

  // team daily report user list
  Future<DashboardTeam> getuserListteam(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DashboardTeam.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

  Future<List<st.StateMaster>> getStates({required String url}) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return List.from(json.decode(response.body)['data']).map((e) => st.StateMaster.fromJson(e)).toList();
    } else {
      throw Exception("Error getting state response");
    }
  }

  Future<List<ct.CityMaster>> getCities({required String url}) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return List.from(json.decode(response.body)['data']).map((e) => ct.CityMaster.fromJson(e)).toList();
    } else {
      throw Exception("Error getting city response");
    }
  }

  Future<TourModel> getTourExpenses(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return TourModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return TourModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting tour expense");
    }
  }

  Future<LeaveTypeModel> getLeaveType(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LeaveTypeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LeaveTypeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<LeaveDataModel> getLeave(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LeaveDataModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LeaveDataModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting report custom fields response");
    }
  }

  Future<BaseModel> updateProfilePic(String url, String? imgPath) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userid') ?? '';

    var request = http.MultipartRequest("POST", Uri.parse(url));

    request.fields['userMasterID'] = userId;

    if (imgPath != null && imgPath.isNotEmpty) {
      String mimeType = getMimeType(imgPath);

      request.files.add(
        await http.MultipartFile.fromPath(
          'photo',
          imgPath,
          contentType: MediaType.parse(mimeType),
        ),
      );
    }
    await applyCommonHeaders(request, passedCurrentPermission: "");

    var response = await request.send();

    ApiResponseHandler.handleStreamedResponse(response, url: url);

    if (response.statusCode == 200) {
      var responseString = await response.stream.bytesToString();
      return BaseModel.fromJson(jsonDecode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error while getting update profile pic");
    }
  }


  Future<DashboardTeam> getDashboardTeam(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DashboardTeam.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DashboardTeam.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting dashboard team response");
    }
  }

  Future<TeamExpenseRequest> getTeamExpenseRequest(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return TeamExpenseRequest.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return TeamExpenseRequest.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting team expense.");
    }
  }

  Future<GatePassCompanyModel> getCompanyList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GatePassCompanyModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GatePassCompanyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Company List.");
    }
  }

  //BranchListModel
  Future<List<CompanyBranchListModel>> BranchList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return List.from(json.decode(response.body)).map((e) => CompanyBranchListModel.fromJson(e)).toList();
    } else {
      throw Exception("Error getting branch response");
    }
  }

  Future<EmployeeListModel> getEmployeeListModel(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 70));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmployeeListModel.fromJson(timeoutResponse);
    } else {
      throw Exception('Error getting Employee List response');
    }
  }

//  add update task
  Future<BaseModel> addUpdateTask({
    required String url,
    required String taskDesc,
    required List<AttachmentsToSend> attachment,
  }) async {
    List<String> oldAttachments = [];
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("userid");

    var request = http.MultipartRequest('POST', Uri.parse(url));
    attachment.forEach((element) async {
      if (element.fromInit) {
        oldAttachments.add(element.filename);
      }
      if (element.attachment == null || element.attachment == "" || element.fromInit) {
      } else {
        await _addFile(request, element.attachment, element.filename, fieldName: 'attachment');
      }
    });
    request.fields['taskDesc'] = taskDesc;
    request.fields['userMasterID'] = "${userId}";
    await applyCommonHeaders(request);
    request.fields['oldAttachments'] = oldAttachments.join(', ');

    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);

    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting add/update task");
    }
  }

  Future<BaseModel> updateTaskStage({
    required String url,
    required String remark,
    required String user_TasksID,
    required String tasks_stagesID,
    required AttachmentsToSend attachment,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment.attachment == null || attachment.attachment == "") {
    } else {
      await _addFile(request, attachment.attachment, attachment.filename, fieldName: 'attachment');
    }
    await applyCommonHeaders(request);
    request.fields['remark'] = remark;
    request.fields['user_TasksID'] = user_TasksID;
    request.fields['tasks_stagesID'] = tasks_stagesID;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);

    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting add/update task");
    }
  }

  Future<BaseModel> addassetsmaster(
      {required String url,
      required String assetSerialNo,
      required String assetName,
      required String quantity,
      required String assetCategoryID,
      required String description,
      required String purchaseDate,
      required String createBy,
      required String createByIp,
      required String companyMasterID,
      required var filename,
      required attachment,
      required extension}) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'assetDocument');
    }

    await applyCommonHeaders(request);
    request.fields['assetSerialNo'] = assetSerialNo;
    request.fields['assetName'] = assetName;
    request.fields['assetCategoryID'] = assetCategoryID;
    request.fields['description'] = description;
    request.fields['purchaseDate'] = purchaseDate;
    request.fields['quantity'] = quantity;
    request.fields['createBy'] = createBy;
    request.fields['createByIp'] = createByIp;
    request.fields['companyMasterID'] = companyMasterID;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);

    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error User Document");
    }
  }

  // update assets master
  Future<BaseModel> updateassetmaster(
      {required String url,
      required String assetMasterID,
      required String quantity,
      required String assetCategoryID,
      required String assetSerialNo,
      required String description,
      required String assetName,
      required String purchaseDate,
      required String updateBy,
      required String updateByIp,
      required String companyMasterID,
      required var filename,
      required attachment,
      required extension}) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'assetDocument');
    }

    await applyCommonHeaders(request);
    request.fields['assetCategoryID'] = assetCategoryID;
    request.fields['assetMasterID'] = assetMasterID;
    request.fields['assetSerialNo'] = assetSerialNo;
    request.fields['description'] = description;
    request.fields['assetName'] = assetName;
    request.fields['quantity'] = quantity;
    request.fields['purchaseDate'] = purchaseDate;
    request.fields['updateBy'] = updateBy;
    request.fields['updateByIp'] = updateByIp;
    request.fields['companyMasterID'] = companyMasterID;
    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);

    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error User Document");
    }
  }

  Future<GetDesignationModel> getdesignation(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetDesignationModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

  Future<MyCheckListModel> mychecklist(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MyCheckListModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

  //
  Future<GetCheckListQuestionModel> getchecklist(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetCheckListQuestionModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

  //
  Future<GetCheckListModel> getchecklistitem(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetCheckListModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

  //
  Future<EditCheckListDataModel> editchecklistdata(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditCheckListDataModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

  Future<LeaveAuthorizationModel> getleaveauth(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LeaveAuthorizationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LeaveAuthorizationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting leave authorization list.");
    }
  }

  //
  Future<CatListAssetMasterModel> categorylist(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return CatListAssetMasterModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

  Future<AddAsignAssetsModel> addasignassets({
    required String url,
    required String userMasterID,
    required int assetCategoryID,
    required int assetMasterID,
    required String quantity,
    required String description,
    required String assignDate,
    required String createBy,
    required String createByIp,
    required List<File> images,
    required var Filename,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));

    if (images.isNotEmpty) {
      for (int i = 0; i < images.length; i++) {
        String ext = images[i].path.toString().split('.').last.toLowerCase();
        String mimetype = "";

        if (ext == "pdf") {
          mimetype = 'application/pdf';
        } else if (ext == "jpg" || ext == "jpeg") {
          mimetype = 'image/jpeg';
        } else if (ext == "png") {
          mimetype = 'image/png';
        } else if (ext == "gif") {
          mimetype = 'image/gif';
        } else if (ext == "doc") {
          mimetype = 'application/msword';
        } else if (ext == "docx") {
          mimetype = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
        } else if (ext == "xls") {
          mimetype = 'application/vnd.ms-excel';
        } else if (ext == "xlsx") {
          mimetype = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
        }

        request.files.add(
          http.MultipartFile.fromBytes(
            'assetImages',
            await images[i].readAsBytes(),
            contentType: mimetype.isNotEmpty ? MediaType.parse(mimetype) : null,
            filename: images[i].path.split("/").last,
          ),
        );
      }
    }

    await applyCommonHeaders(request);
    request.fields['userMasterID'] = userMasterID.toString();
    request.fields['assetCategoryID'] = assetCategoryID.toString();
    request.fields['assetMasterID'] = assetMasterID.toString();
    request.fields['description'] = description;
    request.fields['quantity'] = quantity;
    request.fields['assignDate'] = assignDate;
    request.fields['createBy'] = createBy;
    request.fields['createByIp'] = createByIp;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddAsignAssetsModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error User Document");
    }
  }

  Future<EditAsignAssetsModel> editassets(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditAsignAssetsModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

//
  Future<BaseModel> updateasignassets({
    required String url,
    required String assignAssetToEmployeeID,
    required String userMasterID,
    required int assetCategoryID,
    required String quantity,
    required int assetMasterID,
    required String description,
    required String assignDate,
    required String updateBy,
    required String updateByIp,
    required List<File> images,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));

    // Add files with automatic boundary generation
    for (int i = 0; i < images.length; i++) {
      String mimeType = getMimeType(images[i].path);
      request.files.add(
        http.MultipartFile(
          'assetImages',
          images[i].readAsBytes().asStream(),
          images[i].lengthSync(),
          filename: images[i].path.split('/').last,
          contentType: MediaType.parse(mimeType),
        ),
      );
    }
    await applyCommonHeaders(request);
    // Set other form fields
    request.fields['assignAssetToEmployeeID'] = assignAssetToEmployeeID.toString();
    request.fields['userMasterID'] = userMasterID;
    request.fields['assetCategoryID'] = assetCategoryID.toString();
    request.fields['assetMasterID'] = assetMasterID.toString();
    request.fields['description'] = description;
    request.fields['quantity'] = quantity;
    request.fields['assignDate'] = assignDate;
    request.fields['updateBy'] = updateBy;
    request.fields['updateByIp'] = updateByIp;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error User Document");
    }
  }

  Future<AssetsNameModel> assetsname(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AssetsNameModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

  Future<AssetsCategoryModel> assetscategory(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AssetsCategoryModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

  Future<AssignAssetModel> assignassets(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AssignAssetModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting user list.");
    }
  }

  Future<AssetCategoryListModel> assetscategorylist(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AssetCategoryListModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting category of list.");
    }
  }

  Future<AssetCategoryAddModel> assetscategoryadd(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AssetCategoryAddModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting add category data.");
    }
  }

  Future<GetAssetCategoryEditModel> geteditassetcat(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetAssetCategoryEditModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting add category data.");
    }
  }

  Future<LeaveDataShowModel> getleavAuthdatashow(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LeaveDataShowModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LeaveDataShowModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting LeaveAuth Data Show.");
    }
  }

  Future<OptionalLeaveModel> getOptionalLeave(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return OptionalLeaveModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return OptionalLeaveModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting LeaveAuth Data Show.");
    }
  }

  Future<NewBirthdayModel> getBirthdayList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return NewBirthdayModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return NewBirthdayModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting birthday Data Show.");
    }
  }

  Future<TicketModel> getTicketsApi(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return TicketModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return TicketModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting TicketModel.");
    }
  }

  Future<ViewTicketModel> getViewTicketsData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ViewTicketModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ViewTicketModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting ViewTicketModel.");
    }
  }

  Future<TicketChatModel> getTicketChatData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return TicketChatModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return TicketChatModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting TicketChatModel.");
    }
  }

  Future<FilterTicketModel> filterTicket(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return FilterTicketModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return FilterTicketModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting TicketModel.");
    }
  }

  Future<EditTicketModel> editTicketApi(String url, String body) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditTicketModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditTicketModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting EditTicketModel.");
    }
  }

  Future<TicketUpdatesModel> getTicketUpdatesApi({
    required String url,
    required String message,
    required var filename,
    required attachment,
    required extension,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'attachments');
    }
    await applyCommonHeaders(request);
    request.fields['message'] = message;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return TicketUpdatesModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return TicketUpdatesModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting TicketUpdatesModel ");
    }
  }

  Future<AddTicketModel> addTicketApi({
    required String url,
    required String description,
    required String ticketCategoryId,
    required String ticketSubCategoryId,
    required String title,
    required List<AttachmentsToSend> attachment,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    attachment.forEach((element) async {
      if (element.attachment == null || element.attachment == "") {
      } else {
        await _addFile(request, element.attachment, element.filename, fieldName: 'attachments');
      }
    });
    await applyCommonHeaders(request);
    request.fields['description'] = description;
    request.fields['ticketCategoryId'] = ticketCategoryId;
    request.fields['ticketSubCategoryId'] = ticketSubCategoryId;
    request.fields['title'] = title;
    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddTicketModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return AddTicketModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting AddTicketModel ");
    }
  }

  Future<BaseModel> updateTicketApi({
    required String url,
    required String description,
    required String ticketCategoryId,
    required String ticketSubCategoryId,
    required String title,
    required String priority,
    required String status,
    required String assignee,
    required String? comment,
    required List<AttachmentsToSend> attachment,
  }) async {
    var request = http.MultipartRequest('PUT', Uri.parse(url));
    attachment.forEach((element) async {
      if (element.attachment == null || element.attachment == "" || element.fromInit) {
      } else {
        await _addFile(request, element.attachment, element.filename, fieldName: 'attachments');
      }
    });
    await applyCommonHeaders(request);
    request.fields['description'] = description;
    request.fields['ticketCategoryId'] = ticketCategoryId;
    request.fields['ticketSubCategoryId'] = ticketSubCategoryId;
    request.fields['title'] = title;
    request.fields['priority'] = priority;
    request.fields['status'] = status;
    request.fields['assignee'] = assignee;
    if (comment != null) request.fields['comment'] = comment;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting updateTicketApi ");
    }
  }

  Future<BaseModel> updateDeclaration({
    required String url,
    required String userMasterID,
    required String tdsSubSectionID,
    required String assessmentYear,
    required String declarationAmount,
    required String remarks,
    required String createBy,
    required List<AttachmentsToSend> attachment,
  }) async {
    List<String> oldAttachments = [];
    var request = http.MultipartRequest('POST', Uri.parse(url));
    attachment.forEach((element) async {
      if (element.fromInit) {
        oldAttachments.add(element.filename);
      }
      if (element.attachment == null || element.attachment == "" || element.fromInit) {
      } else {
        await _addFile(request, element.attachment, element.filename, fieldName: "attachments");
      }
    });

    await applyCommonHeaders(request);
    request.fields['userMasterID'] = userMasterID;
    request.fields['tdsSubSectionID'] = tdsSubSectionID;
    request.fields['assessmentYear'] = assessmentYear;
    request.fields['declarationAmount'] = declarationAmount;
    request.fields['oldAttachments'] = oldAttachments.join(', ');
    request.fields['remarks'] = remarks;
    request.fields['createBy'] = createBy;
    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data ");
    }
  }

  Future<BaseModel> addExpense({
    required String url,
    required Map req,
    required List<List<AttachmentsToSend>> attachment,
    required List<Map> expenseTransaction,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));

    attachment.forEach((attachments) async {
      attachments.forEach((element) async {
        if (element.attachment == null || element.attachment == "" || element.fromInit) {
        } else {
          await _addFile(request, element.attachment, element.filename, fieldName: 'attachFile');
        }
      });
    });

    await applyCommonHeaders(request);
    request.fields['ToursMasterID'] = req["ToursMasterID"] ?? "null";
    request.fields['projectID'] = req["projectID"] ?? "null";
    request.fields['createBy'] = req["createBy"] ?? "null";
    request.fields['expense_date'] = req["expense_date"] ?? "null";
    request.fields['visitID'] = req["visitID"] ?? "null";
    final serviceDate = req["serviceDate"];
    if (serviceDate != null && serviceDate.toString().trim().isNotEmpty) {
      request.fields['serviceDate'] = serviceDate.toString();
    }

    final serviceNumber = req["serviceNumber"];
    if (serviceNumber != null && serviceNumber.toString().trim().isNotEmpty) {
      request.fields['serviceNumber'] = serviceNumber.toString();
    }
    for (int i = 0; i < expenseTransaction.length; i++) {
      Map currentMap = expenseTransaction[i];
      currentMap.forEach((key, value) {
        if (value != null && value != "null") {
          // Keep old logic of not adding "0" value for price rule ID
          if (key.toString() == "expensePriceRuleID$i" && value.toString() == "0") {
            return;
          }
          request.fields[key.toString()] = value.toString();
        }
      });
    }

    log('${jsonEncode(request.fields)}');

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data ");
    }
  }

  Future<WorkAnniversaryModel> getAnniversaryList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return WorkAnniversaryModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return WorkAnniversaryModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting anniversary Data Show.");
    }
  }

  Future<MasterShiftModel> getMasterShiftData({required String url, required String body}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MasterShiftModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MasterShiftModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data.");
    }
  }

  Future<EditShiftModel> loadEditShiftData({required String url}) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditShiftModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditShiftModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data.");
    }
  }

  Future<LeaveDateModel> getLeaveDate(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LeaveDateModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LeaveDateModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting in leave date.");
    }
  }

  Future<getVehicleMeterDetailsModel> getVechileMeterDetails(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return getVehicleMeterDetailsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return getVehicleMeterDetailsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Vehicle Meter Details Model list.");
    }
  }

  //
  Future<LeaveBalanceModel> leaveBalanceList(
    String url,
  ) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LeaveBalanceModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LeaveBalanceModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting leave balance list.");
    }
  }

  // task
  //Get All Task Stages Model
  Future<GetAllTaskStagesModel> getTaskStagesList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetAllTaskStagesModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetAllTaskStagesModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Task Stages list.");
    }
  }

  Future<BaseModel> updateUserTask({
    required String url,
    required String userMasterID,
    required String TaskName,
    required String TaskDesc,
    required String TaskWeightage,
    required String parentTaskUserId,
    required String hasSubTask,
    required String priority,
    required String taskType,
    required String isRecurringType,
    required String recurringTimeline,
    required String startDate,
    required String startTime,
    required String endDate,
    required String allTaskStage,
    required String createBy,
    required String createByIp,
    required dynamic taskStatus,
    required dynamic tasksstagesID,
    final String? updateBy,
    final String? updateByIp,
    final String? userTasksID,
    var filename,
    attachment,
    extension,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "" || filename == "null" || attachment == "null") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'attachment');
    }
    await applyCommonHeaders(request);
    request.fields['userMasterID'] = userMasterID;
    request.fields['TaskName'] = TaskName;
    request.fields['TaskDesc'] = TaskDesc;
    request.fields['priority'] = priority;
    request.fields['tasktype'] = taskType.toString();
    request.fields['isrecurringtype'] = isRecurringType;
    request.fields['recurringtimeline'] = recurringTimeline;
    request.fields['startDate'] = startDate;
    request.fields['startTime'] = startTime;
    request.fields['endDate'] = endDate;
    request.fields['tasks_stagesID'] = tasksstagesID;
    request.fields['allTaskStage'] = allTaskStage;
    request.fields['taskStatus'] = taskStatus;
    request.fields['TaskWeightage'] = TaskWeightage;
    request.fields['parentuserTasksID'] = parentTaskUserId;
    request.fields['hasSubTask'] = hasSubTask;
    request.fields['user_TasksID'] = userTasksID!;
    request.fields['updateBy'] = updateBy!;
    request.fields['updateByIp'] = updateByIp!;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    print(request.fields);
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting add/update user task");
    }
  }

  //AddUpdateUserTaskModel
  Future<BaseModel> addUserTask({
    required List<SubTaskModel> taskList,
    required String url,
    required String createBy,
    required String cmpId,
    required bool isFromTask,
    required String createByIp,
    required dynamic taskStatus,
    required String? taskDataType,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    await applyCommonHeaders(request);
    for (int i = 0; i < taskList.length; i++) {
      SubTaskModel data = taskList[i];
      if (data.attachment == null || data.attachment == "") {
      } else {
        await _addFile(request, data.attachment, data.filename, fieldName: 'attachment');
      }
      request.fields['userMasterID$i'] = isFromTask ? createBy.toString() : data.userId.toString();
      request.fields['companyMasterID$i'] = isFromTask ? cmpId.toString() : data.compId.toString();
      request.fields['TaskName$i'] = data.taskName ?? '';
      request.fields['TaskDesc$i'] = data.taskDescription ?? '';
      request.fields['priority$i'] = data.priority;
      request.fields['startDate$i'] = data.startDate ?? '';
      request.fields['startTime$i'] = data.startTime ?? '';
      request.fields['endDate$i'] = data.endDate ?? '';
      request.fields['hasSubTask$i'] = data.hasSubTask ?? '';
      request.fields['tasks_stagesID$i'] = data.taskStageId ?? '';
      request.fields['allTaskStage$i'] = data.allTaskStage ?? '';
      request.fields['taskStatus$i'] = taskStatus ?? '';
      request.fields['taskWeightage$i'] = data.taskWeightage.toString();
      request.fields['taskDataType$i'] = data.taskDataType!;
      request.fields['isattachment$i'] = data.attachment != null && data.attachment != '' ? 'yes' : 'no';
      request.fields['createBy$i'] = createBy;
      request.fields['createByIp$i'] = createByIp;
    }

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting add/update user task");
    }
  }

  //Get All Task Stages Model
  Future<GetTaskByCompanyIdModel> getTaskbyCompanyList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetTaskByCompanyIdModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetTaskByCompanyIdModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Task list.");
    }
  }

  //
  Future<GetAllTaskModel> getAllTaskDataList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetAllTaskModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetAllTaskModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Task data.");
    }
  }

  //// task ami mam
  Future<MyTaskModel> myTaskList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MyTaskModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MyTaskModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting add task.");
    }
  }

  Future<UserStageModel> getTaskStage(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return UserStageModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return UserStageModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting authorizer list response");
    }
  }

  Future<TaskTrackStageModel> getTaskTrackData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return TaskTrackStageModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return TaskTrackStageModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting authorizer list response");
    }
  }

  Future<TaskCountModel> getTaskCount(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return TaskCountModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return TaskCountModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting attendance");
    }
  }

  Future<EmployeeStatusModel> employeeAttendanceStatus(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeStatusModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmployeeStatusModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting employee attendance status!");
    }
  }

  //attendancePolicyModel
  Future<attendancePolicyModel> getattendancepolicy(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return attendancePolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return attendancePolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting attendance Policy.");
    }
  }

  Future<HrLeaveBalanceModel> getHrLeaveOpeningBalance(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return HrLeaveBalanceModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return HrLeaveBalanceModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting attendance Policy.");
    }
  }

  Future<MonthlyLeaveAddedModel> getMonthlyLeaveOpeningBalance(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MonthlyLeaveAddedModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MonthlyLeaveAddedModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting attendance Policy.");
    }
  }

  Future<MonthlyLeaveUsedModel> getMonthlyLeaveUsed(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MonthlyLeaveUsedModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MonthlyLeaveUsedModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting attendance Policy.");
    }
  }

  Future<Branch_Model> branch(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return Branch_Model.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return Branch_Model.fromJson(timeoutResponse);
    } else {
      throw Exception("Error Branch data.");
    }
  }

  Future<Department_Model> department(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return Department_Model.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return Department_Model.fromJson(timeoutResponse);
    } else {
      throw Exception("Error department data.");
    }
  }

  Future<Designation_Model> Designation(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return Designation_Model.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return Designation_Model.fromJson(timeoutResponse);
    } else {
      throw Exception("Error Designation data.");
    }
  }

  Future<EmployeeJoiningModel> getEmployeeJoining(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeJoiningModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmployeeJoiningModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Employee Joining.");
    }
  }

  Future<HolidayPolicyModel> getHoliday(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return HolidayPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return HolidayPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Holiday Policy.");
    }
  }

  Future<leaveauthorizationRequest_Model> getleaveauthorizationRequest(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return leaveauthorizationRequest_Model.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return leaveauthorizationRequest_Model.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Holiday Policy.");
    }
  }

  Future<authorizationRequest_Model> getauthorizationRequest(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return authorizationRequest_Model.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return authorizationRequest_Model.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Holiday Policy.");
    }
  }

  Future<reportsToModel> getreportsTo(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return reportsToModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return reportsToModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting reports to.");
    }
  }

  Future<ShiftModel> getShift(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ShiftModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ShiftModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Shift.");
    }
  }

  Future<ViewShiftModel> getShiftList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ViewShiftModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ViewShiftModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting shift list.");
    }
  }

  Future<signaturelist_Modal> signaturelist(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return signaturelist_Modal.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return signaturelist_Modal.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Signature List Data!.");
    }
  }

//left
  Future<WeekOfPolicyModel> getWeekOfList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return WeekOfPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return WeekOfPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting week of list.");
    }
  }

  //
  Future<WeekoffModel> getWeekoff(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return WeekoffModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return WeekoffModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Weekoff.");
    }
  }

  Future<BranchDetailsModel> getBranchDetails({required String url}) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      // debug//
      return BranchDetailsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BranchDetailsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting branch details response");
    }
  }

  Future<viewVisitReportModel> viewvisitreport(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return viewVisitReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return viewVisitReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Visit Report Data!.");
    }
  }

  Future<AttendanceCalendarModel> calender(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      Map<String, dynamic> jsonDataMap = json.decode(response.body);

      // Extract the "data" array
      List<Map<String, dynamic>> data = List<Map<String, dynamic>>.from(jsonDataMap['data']);

      // Create a map to hold the key-value pairs
      Map<String, List<dynamic>> resultMap = {};

      // Loop through the data and populate the resultMap
      data.forEach((item) {
        item.forEach((key, value) {
          resultMap[key] ??= []; // Initialize the list if it doesn't exist
          resultMap[key]!.add(value); // Add the value to the list
        });
      });

      return AttendanceCalendarModel.fromJson(json.decode(response.body), resultMap);
    } else if (response.statusCode == sessionTimeout) {
      return AttendanceCalendarModel.fromJson(timeoutResponse, {});
    } else {
      throw Exception("Error getting calender.");
    }
  }

  // view address
  Future<AddressViewModel> addressview(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddressViewModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting View Address.");
    }
  }

  // Edit address
  Future<EditAddressModel> Editaddress(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditAddressModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting edit Address.");
    }
  }

  // add address
  Future<AddAddressModel> addaddress(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddAddressModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting Add Address.");
    }
  }

  // view Experience
  Future<GetExperienceModel> getexperience(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetExperienceModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting view Experience.");
    }
  }

  // edit Experience
  Future<EditExperienceModel> EditExpe(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditExperienceModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting get edit Experience.");
    }
  }

  // add Experience
  Future<AddExperienceModel> addexperience(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddExperienceModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting Add Experience.");
    }
  }

  // Get family
  Future<GetFamilyModel> getfamily(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetFamilyModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting  Get family.");
    }
  }

  // edit family
  Future<EditFamilyModel> EditFamily(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditFamilyModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting  Get family.");
    }
  }

  // add family
  Future<AddFamilyModel> addfamily(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddFamilyModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting add family.");
    }
  }

  // get edu
  Future<GetEducationModel> geteducation(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEducationModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting get Edu.");
    }
  }

  // add edu
  Future<AddEducationModel> addEducationDetails(
      {required String url,
      required String userMasterID,
      required String qualification,
      required String yearOfPassing,
      required String grade,
      required String percentageObtained,
      required String institute,
      required String university,
      required var verifyBy,
      required int verifyStatus,
      required String createBy,
      required var filename,
      required attachment,
      required extension}) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'degree');
    }

    await applyCommonHeaders(request);
    request.fields['userMasterID'] = userMasterID.toString();
    request.fields['qualification'] = qualification;
    request.fields['yearOfPassing'] = yearOfPassing;
    request.fields['grade'] = grade;
    request.fields['percentageObtained'] = percentageObtained;
    request.fields['institute'] = institute;
    request.fields['university'] = university;
    request.fields['verifyBy'] = verifyBy != null ? createBy.toString() : '0';
    request.fields['verifyStatus'] = verifyStatus.toString();
    request.fields['createBy'] = createBy.toString();
    request.fields['createByIp'] = "";

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddEducationModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error sending message");
    }
  }

  // get edit edu
  Future<GetEditEducationModel> getediteducation(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEditEducationModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting add edu.");
    }
  }

  Future<GetEditEducationModel> UpdateEducationDetails(
      {required String url,
      required String userEducationID,
      required String qualification,
      required String yearOfPassing,
      required String grade,
      required String percentageObtained,
      required String institute,
      required String university,
      required bool verifyStatus,
      required String updateBy,
      required var filename,
      required attachment,
      required extension}) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'degree');
    }

    await applyCommonHeaders(request);
    request.fields['userEducationID'] = userEducationID.toString();
    request.fields['qualification'] = qualification;
    request.fields['yearOfPassing'] = yearOfPassing;
    request.fields['grade'] = grade;
    request.fields['percentageObtained'] = percentageObtained;
    request.fields['institute'] = institute;
    request.fields['university'] = university;
    request.fields['updateBy'] = updateBy.toString();
    request.fields['updateByIp'] = "";
    request.fields['verifyStatus'] = verifyStatus ? "1" : "0";

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEditEducationModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error Update Edu");
    }
  }

  // get employee document
  Future<EmployeeDocumentListModel> getemployeedoc(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeDocumentListModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting Get Emp Document.");
    }
  }

  // add employee document
  Future<AddEmployeeDocumentModel> addempdoc(
      {required String url,
      required String userMasterID,
      required String documentListID,
      required var verifyBy,
      required String verifyStatus,
      required String createBy,
      required var filename,
      required dynamic attachment,
      required var filename2,
      required dynamic attachment2,
      required String panCardCtrl,
      required String aadharCardCtrl,
      required String aadharCardNameCtrl,
      required String expiryDate,
      required bool isExpiry,
      bool isMultiPageAadharCard = true}) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));

    await _addFile(request, attachment, filename);
    await _addFile(request, attachment2, filename2);

    if (aadharCardNameCtrl.isNotEmpty && aadharCardCtrl.isNotEmpty) {
      request.fields['nameOnDocument'] = aadharCardNameCtrl;
      request.fields['documentNumber'] = aadharCardCtrl;
      request.fields['isMultiPageAadharCard'] = isMultiPageAadharCard.toString();
    }

    if (panCardCtrl.isNotEmpty) {
      request.fields['documentNumber'] = panCardCtrl;
    }

    if (isExpiry) {
      request.fields['expiryDate'] = expiryDate;
    }

    await applyCommonHeaders(request);

    request.fields['userMasterID'] = userMasterID.toString();
    request.fields['documentListID'] = documentListID;
    request.fields['verifyBy'] = verifyBy != null ? createBy.toString() : '0';
    request.fields['verifyStatus'] = verifyStatus;
    request.fields['createBy'] = createBy;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddEmployeeDocumentModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error User Document");
    }
  }

  // list of document emp
  Future<DocumentListModel> documentlist(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DocumentListModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting Employee Document");
    }
  }

  Future<EditDocumentListModel> getEditdocumentlist(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditDocumentListModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting Employee Document");
    }
  }

  Future<AttendanceCorrectionModel> getAttendanceCorrectionData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AttendanceCorrectionModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AttendanceCorrectionModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting anniversary Data Show.");
    }
  }

  Future<EditAttendanceModel> getEditAttendanceData(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditAttendanceModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditAttendanceModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting attendance data.");
    }
  }

  Future<ShiftDataModel> getShiftsDataList(
    String url,
  ) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ShiftDataModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ShiftDataModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting shift data.");
    }
  }

  Future<AddInterviewModel> addInterview(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddInterviewModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddInterviewModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting add interview");
    }
  }

  Future<DepartmentModel> departmentList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DepartmentModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DepartmentModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting department list");
    }
  }

  Future<DesignationModel> designationList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DesignationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DesignationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting designation list");
    }
  }

  Future<EmployeeOnboardModel> employeeOnBoard(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeOnboardModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmployeeOnboardModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting employee on board");
    }
  }

  Future<AddCompanyContactModel> addCompanyContact(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddCompanyContactModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddCompanyContactModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting add company contact");
    }
  }

  Future<PreBoardingFormCustomizeValueModel> preBoardInformCustomizeValue(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PreBoardingFormCustomizeValueModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PreBoardingFormCustomizeValueModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting preboarding form customize value");
    }
  }

  Future<PreBoardingFormCustomizeModel> preBoardInformCustomize(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PreBoardingFormCustomizeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PreBoardingFormCustomizeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting preboarding form customize");
    }
  }

  Future<UserPreboardingRequestModel> userPreBoarding(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return UserPreboardingRequestModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return UserPreboardingRequestModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting userpre boarding");
    }
  }

  Future<HrPreBoardingModel> hrPreBoarding(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return HrPreBoardingModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return HrPreBoardingModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Hr PreBoarding");
    }
  }

  Future<MoreInfoModel> moreInfo(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MoreInfoModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MoreInfoModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting MoreInfo");
    }
  }

  Future downloadAdminChecklistSheet(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return response;
    } else if (response.statusCode == sessionTimeout) {
      return MoreInfoModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting add category data.");
    }
  }

  Future downloadGatePassSheet(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return response;
    } else if (response.statusCode == sessionTimeout) {
      return MoreInfoModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response.");
    }
  }

  Future downloadSheet(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return response;
    } else if (response.statusCode == sessionTimeout) {
      return MoreInfoModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response.");
    }
  }

  Future downloadGetGatePassSheet(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return response;
    } else if (response.statusCode == sessionTimeout) {
      return MoreInfoModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response.");
    }
  }

  Future<MissPunchOutReportModel> misspunchout(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MissPunchOutReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MissPunchOutReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Miss PunchOut");
    }
  }

  //Punchin And PunchOut Dashboard
  Future<PunchinAndPunchOutDashboardModel> PunchinPunchOutDashboard(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PunchinAndPunchOutDashboardModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PunchinAndPunchOutDashboardModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Payroll Bar Graph");
    }
  }

  // Punch In & Out pie chart
  Future<PunchInAndPunchOutPieModel> punchinoutpiechart(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PunchInAndPunchOutPieModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PunchInAndPunchOutPieModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Punch In & Out pie chart");
    }
  }

  // Attendance Graph
  Future<AttendanceGraphModel> attendancegraph(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AttendanceGraphModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AttendanceGraphModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Attendance Graph");
    }
  }

  //Payroll bar graph
  Future<PayRollBarBarGraphModel> payrollbargraph(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PayRollBarBarGraphModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PayRollBarBarGraphModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Payroll Bar Graph");
    }
  }

  //Request Box
  Future<RequestBox_Model> requestbox(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return RequestBox_Model.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return RequestBox_Model.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Payroll Bar Graph");
    }
  }

  Future<FetchSentimentModel> fetchSentiment(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return FetchSentimentModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return FetchSentimentModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting sentiment analysis");
    }
  }

  Future<SentimentModel> sentimentAnalysisApi({required String url, required String body}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SentimentModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return SentimentModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting sentimentAnalysisApi");
    }
  }

  Future<checkListFillStatusModel> checkListStatus({required String url, required String body}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return checkListFillStatusModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return checkListFillStatusModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting sentimentAnalysisApi");
    }
  }

  Future<SentimentListModel> getSentimentList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SentimentListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return SentimentListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting user list.");
    }
  }

  //Ticket Dashboard
  Future<TicketDashboardModel> getTicketDashboard(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return TicketDashboardModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return TicketDashboardModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting ticket dashboard.");
    }
  }

  Future<UserInboxModel> getUserInboxApi(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return UserInboxModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return UserInboxModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting ticket dashboard.");
    }
  }

  Future<GatePassDashboardModel> getGatePassDashboardCount(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GatePassDashboardModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GatePassDashboardModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting attendance");
    }
  }

  Future<BranchModel> getBranchList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BranchModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BranchModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting branch list data.");
    }
  }

  //edit branch
  Future<EditBranchModel> editBranch(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditBranchModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditBranchModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting user list.");
    }
  }

  Future<DepartmentListModel> getAllDepartmentList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DepartmentListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DepartmentListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Department of list.");
    }
  }

  Future<DepartmentAddModel> departmentAdd(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DepartmentAddModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DepartmentAddModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting add Department data.");
    }
  }

  Future<DepartmentEditModel> getEditDepartment(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DepartmentEditModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DepartmentEditModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Edit Department data.");
    }
  }

  Future<DesignationListModel> getDesignationList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DesignationListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DesignationListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Designation list.");
    }
  }

  Future<DesignationJobAndNameModel> designationAdd(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DesignationJobAndNameModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DesignationJobAndNameModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error Getting Add Designation Data.");
    }
  }

  Future<CompanyMasterListModel> companyMasterList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return CompanyMasterListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return CompanyMasterListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Company Master");
    }
  }

  Future<CompanyTypeModel> companyTypeList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return CompanyTypeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return CompanyTypeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Company Type");
    }
  }

  Future<BaseModel> addCompanyMaster({
    required String url,
    required var filename,
    required var attachment,
    required var attachment2,
    required var filename2,
    required var attachment3,
    required var filename3,
    required String companyName,
    required String companyAddress,
    required String companyWebsite,
    required String companyEmail,
    required String companyTypeid,
    required String ownerName,
    required String ownerFatherName,
    required String cpName,
    required String cpMobileNo,
    required String cpEmail,
    required String parentCompanyMasterID,
    required String subCompanyRequired,
    required String employeeCodePattern,
    required String employeeCodeType,
    required String panNumber,
    required String tanNumber,
    required String expenseDatePicker,
    required String status,
    required int cityMasterID,
    required String createBy,
    required String tdsdeduction,
    required String cinNumber,
    required String fileUploadType,
    required String otBasedOn,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'companyLogo');
    }

    if (attachment2 == null || attachment2 == "") {
    } else {
      await _addFile(request, attachment2, filename2, fieldName: 'authorizedSignature');
    }
    if (attachment3 == null || attachment3 == "") {
    } else {
      await _addFile(request, attachment3, filename3, fieldName: 'letterHead');
    }

    await applyCommonHeaders(request);
    request.fields['companyName'] = companyName;
    request.fields['companyAddress'] = companyAddress;
    request.fields['companyWebsite'] = companyWebsite;
    request.fields['companyEmail'] = companyEmail;
    request.fields['companyTypeid'] = companyTypeid;
    request.fields['ownerName'] = ownerName;
    request.fields['ownerFatherName'] = ownerFatherName;
    request.fields['cpName'] = cpName;
    request.fields['cpMobileNo'] = cpMobileNo;
    request.fields['cpEmail'] = cpEmail;
    request.fields['parentCompanyMasterID'] = parentCompanyMasterID;
    request.fields['subCompanyRequired'] = subCompanyRequired;
    request.fields['employeeCodePattern'] = employeeCodePattern;
    request.fields['employeeCodeType'] = employeeCodeType;
    request.fields['panNumber'] = panNumber;
    request.fields['tanNumber'] = tanNumber;
    request.fields['expenseDatePicker'] = expenseDatePicker;
    request.fields['cityMasterID'] = cityMasterID.toString();
    request.fields['status'] = status.toString();
    request.fields['createBy'] = createBy;
    request.fields['tdsdeduction'] = tdsdeduction;
    request.fields['cinNumber'] = cinNumber;
    request.fields['fileUploadType'] = fileUploadType;
    request.fields['otBasedOn'] = otBasedOn;
    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting AddCompanyMasterModel ");
    }
  }

  Future<ViewCompanyMasterModel> viewCompanyDetails(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ViewCompanyMasterModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ViewCompanyMasterModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting ViewCompanyMasterModel");
    }
  }

  Future<BaseModel> updateCompanyMaster({
    required String url,
    required var filename,
    required var attachment,
    required var attachment2,
    required var attachment3,
    required var filename2,
    required var filename3,
    required int companyMasterID,
    required String companyName,
    required String companyAddress,
    required String companyWebsite,
    required String companyEmail,
    required int companyTypeid,
    required String ownerName,
    required String ownerFatherName,
    required String cpName,
    required String cpMobileNo,
    required String cpEmail,
    required String parentCompanyMasterID,
    required String subCompanyRequired,
    required String employeeCodePattern,
    required String employeeCodeType,
    required String panNumber,
    required String tanNumber,
    required String expenseDatePicker,
    required String status,
    required int cityMasterID,
    required String createBy,
    required String tdsdeduction,
    required String addUserStepper,
    required String uniqueEmpCode,
    required String cinNumber,
    required String fileUploadType,
    required String otBasedOn,
    required String weekOffSalaryType,
    required String ptDeduction,
    required String isAttnStatusChangeable,
    required List<int?> payheadMasterId,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'companyLogo');
    }

    if (attachment2 == null || attachment2 == "") {
    } else {
      await _addFile(request, attachment2, filename2, fieldName: 'authorizedSignature');
    }
    if (attachment3 == null || attachment3 == "") {
    } else {
      await _addFile(request, attachment3, filename3, fieldName: 'letterHead');
    }

    await applyCommonHeaders(request);
    request.fields['companyMasterID'] = companyMasterID.toString();
    request.fields['companyName'] = companyName;
    request.fields['companyAddress'] = companyAddress;
    request.fields['companyWebsite'] = companyWebsite;
    request.fields['companyEmail'] = companyEmail;
    request.fields['companyTypeid'] = companyTypeid.toString();
    request.fields['ownerName'] = ownerName;
    request.fields['ownerFatherName'] = ownerFatherName;
    request.fields['cpName'] = cpName;
    request.fields['cpMobileNo'] = cpMobileNo;
    request.fields['cpEmail'] = cpEmail;
    request.fields['parentCompanyMasterID'] = parentCompanyMasterID;
    request.fields['subCompanyRequired'] = subCompanyRequired;
    request.fields['employeeCodePattern'] = employeeCodePattern;
    request.fields['employeeCodeType'] = employeeCodeType;
    request.fields['panNumber'] = panNumber;
    request.fields['tanNumber'] = tanNumber;
    request.fields['expenseDatePicker'] = expenseDatePicker;
    request.fields['cityMasterID'] = cityMasterID.toString();
    request.fields['status'] = status.toString();
    request.fields['createBy'] = createBy;
    request.fields['tdsdeduction'] = tdsdeduction;
    request.fields['addUserStepper'] = addUserStepper;
    request.fields['uniqueEmpCode'] = uniqueEmpCode;
    request.fields['cinNumber'] = cinNumber;
    request.fields['fileUploadType'] = fileUploadType;
    request.fields['otBasedOn'] = otBasedOn;
    request.fields['ptDeduction'] = ptDeduction;
    request.fields['weekOffSalaryType'] = weekOffSalaryType;
    request.fields['isAttnStatusChangeable'] = isAttnStatusChangeable;

    for (var element in payheadMasterId) {
      request.fields.addAll({
        'payheadMasterId[${payheadMasterId.indexOf(element)}]': element.toString(),
      });
    }

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    print(request.fields);
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting UpdateCompanyMasterModel ");
    }
  }

  //Week Off Policy
  Future<ViewWeekOffPolicyModel> viewWeekOffPolicy(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ViewWeekOffPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ViewWeekOffPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting View Week Of Policy");
    }
  }

  Future<AddWeekOffPolicyModel> addWeekOffPolicy(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddWeekOffPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddWeekOffPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Week Of Policy");
    }
  }

  Future<GetEditWeekOffPolicyModel> editWeekOffPolicy(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEditWeekOffPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetEditWeekOffPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Edit Week Of Policy");
    }
  }

  //Set Authorization
  Future<AuthorizationsListModel> getAuthList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AuthorizationsListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AuthorizationsListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data.");
    }
  }

  Future<AuthCriteriaListModel> getAuthCriteriaList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AuthCriteriaListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AuthCriteriaListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data.");
    }
  }

  Future<AuthMasterListModel> getAuthMasterList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AuthMasterListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AuthMasterListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data.");
    }
  }

  Future<AddAuthModel> addAuthUsers(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddAuthModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddAuthModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting user.");
    }
  }

  Future<AuthDetailModel> getAuthDetail(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AuthDetailModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AuthDetailModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting report custom fields response");
    }
  }

  Future<AuthListModel> getAuthDataList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AuthListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AuthListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<HolidayPolicyListModel> getHolidayPolicyList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return HolidayPolicyListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return HolidayPolicyListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Holiday Policy List");
    }
  }

  Future<ReplaceAuthModel> resetAuthData(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ReplaceAuthModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ReplaceAuthModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting daa");
    }
  }

  //Edit Holiday Policy Model
  Future<EditHolidayPolicyModel> editHolidayPolicy(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditHolidayPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditHolidayPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Holiday Policy Edit");
    }
  }

  Future<RolePermissionModel> getRolePermission(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return RolePermissionModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return RolePermissionModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Holiday Policy Edit");
    }
  }

  Future<RoleListModel> getIndividualRoleList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return RoleListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return RoleListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data");
    }
  }

  Future downloadAttendanceRegister(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return response;
    } else if (response.statusCode == sessionTimeout) {
      return MoreInfoModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error Attendance Register.");
    }
  }

  Future downloadZip(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 120));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return response;
    } else if (response.statusCode == sessionTimeout) {
      return MoreInfoModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error in install zip.");
    }
  }

//   latein earlygo report
  Future<LateInEarlyGoReportModel> lateinEarlyGoReport(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LateInEarlyGoReportModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting Latein EarlyGo Report");
    }
  }

  Future<OverTimeApplicableReportModel> overtimeApplicableReport(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return OverTimeApplicableReportModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting Overtime Applicable Report");
    }
  }

  Future<PunchInPunchOutReportModel> getPunchInPunchOutReport(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PunchInPunchOutReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PunchInPunchOutReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting PunchInPunchOutReportModel.");
    }
  }

  Future<Map<String, dynamic>> getSignedFileURL(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == sessionTimeout) {
      return timeoutResponse;
    } else {
      throw Exception("Error getting signed file URL.");
    }
  }

  Future<LeaveApplicationModel> getLeaveApplicationList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LeaveApplicationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LeaveApplicationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting branch list data.");
    }
  }

  Future<empJoingModel> empJoiningDetail(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return empJoingModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting EmployeeMasterListModel");
    }
  }

  Future<BioMetricSerialModel> bioMetricSericalNo(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BioMetricSerialModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting BioMetricSerialModel");
    }
  }

  Future<BankModel> bankList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BankModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting BankModel");
    }
  }

  Future<EmploymentModel> employmentList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmploymentModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting EmploymentModel");
    }
  }

  Future<BaseModel> addEmpJoining({
    required String url,
    // required var Panfilename,
    // required var Panattachment,
    // required var Aadharattachment2,
    // required var Aadharfilename2,
    required String attendanceFrom,
    required String userMasterID,
    required String employeeCode,
    required String AccountMasterId,
    required String dob,
    required String joiningDate,
    required String leavingDate,
    required String noticePeriod,
    required String applicableDate,
    required String endDate,
    // required String adharName,
    required String pfjoiningDate,
    required String pfbankMasterID,
    required String pfbankIFSC,
    required String pfbankAccountNo,
    required String esicjoiningDate,
    required String bloodgroup,
    required String nationality,
    // required String adharCard,
    required String esicNumber,
    required String esicEndMonth,
    required String pfNumber,
    required String uanNumber,
    // required String pancard,
    required String bankMasterID,
    required String bankIFSC,
    required String bankAccountNo,
    required String retirementAge,
    required String retirementDate,
    required String biometricCode,
    required String biometricSerialNo,
    required String salaryCalculationAct,
    required String overtime,
    required String salarytype,
    required String employment,
    required String createBy,
    required String createByIp,
    required String fullMonthPresence,
    required String nameAsOnBank,
    required String contractorId,
    required String employeeType,
    required String skillCategory,
    required bool sendSkill,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    await applyCommonHeaders(request);
    request.fields['userMasterID'] = userMasterID;
    request.fields['employeeCode'] = employeeCode;
    request.fields['AccountMasterId'] = AccountMasterId;
    request.fields['dob'] = dob;
    request.fields['joiningDate'] = joiningDate;
    request.fields['leavingDate'] = leavingDate;
    request.fields['noticePeriod'] = noticePeriod;
    request.fields['applicableDate'] = applicableDate;
    request.fields['endDate'] = endDate;
    // request.fields['adharName'] = adharName;
    request.fields['pfNumber'] = pfNumber;
    request.fields['pfjoiningDate'] = pfjoiningDate;
    request.fields['pfbankMasterID'] = pfbankMasterID;
    request.fields['pfbankIFSC'] = pfbankIFSC;
    request.fields['pfbankAccountNo'] = pfbankAccountNo;
    request.fields['esicjoiningDate'] = esicjoiningDate;
    request.fields['bloodgroup'] = bloodgroup;
    request.fields['nationality'] = nationality;
    // request.fields['adharCard'] = adharCard;
    request.fields['esicNumber'] = esicNumber;
    request.fields['esicEndMonth'] = esicEndMonth;
    request.fields['esicEndMonth'] = esicEndMonth;
    request.fields['uanNumber'] = uanNumber;
    request.fields['attendanceFrom'] = attendanceFrom;
    request.fields['bankMasterID'] = bankMasterID;
    request.fields['esicNumber'] = esicNumber;
    request.fields['bankIFSC'] = bankIFSC;
    request.fields['bankAccountNo'] = bankAccountNo;
    request.fields['retirementAge'] = retirementAge;
    request.fields['retirementDate'] = retirementDate;
    request.fields['biometricCode'] = biometricCode;
    request.fields['biometricSerialNo'] = biometricSerialNo;
    request.fields['salaryCalculationAct'] = salaryCalculationAct;
    request.fields['overtime'] = overtime;
    request.fields['salarytype'] = salarytype;
    request.fields['employment'] = employment;
    request.fields['createBy'] = createBy;
    request.fields['createByIp'] = createByIp;
    request.fields['fullMonthPresence'] = fullMonthPresence;
    request.fields['nameAsBank'] = nameAsOnBank;
    request.fields['employeeType'] = employeeType;
    if (sendSkill) {
      request.fields['skillCategory'] = skillCategory;
    }
    if (contractorId != '') {
      request.fields['contractorId'] = contractorId;
    }
    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting AddEmpJoining ");
    }
  }

  Future<LateEarlyGoPolicyListModel> lateEarlyGoDropDownList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LateEarlyGoPolicyListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LateEarlyGoPolicyListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting LateEarlyGoPolicyListModel");
    }
  }

  Future<ViewDataLateEarlyGoPolicyModel> lateEarlyGoDropView(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ViewDataLateEarlyGoPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ViewDataLateEarlyGoPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting LateEarlyGoPolicyListModel");
    }
  }

  Future<CompanyDocumentTypeModel> companyDocType(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return CompanyDocumentTypeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return CompanyDocumentTypeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting CompanyDocumentTypeModel");
    }
  }

  Future<AddCompanyDocumentModel> addCompanyDocument(
      {required String url,
      required String userMasterID,
      required String companyDocumentTypeID,
      required String createBy,
      required String createByIp,
      required var filename,
      required attachment,
      required extension}) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'document');
    }

    await applyCommonHeaders(request);
    request.fields['userMasterID'] = userMasterID.toString();
    request.fields['companyDocumentTypeID'] = companyDocumentTypeID;
    request.fields['createBy'] = createBy;
    request.fields['createByIp'] = createByIp;
    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddCompanyDocumentModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error Company Document");
    }
  }

  Future<AddCompanyDocumentModel> UpdateCompanyDocument(
      {required String url,
      required String companyDocumentID,
      required String companyDocumentTypeID,
      required String updateBy,
      required String updateByIp,
      required var filename,
      required attachment,
      required extension}) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'document');
    }

    await applyCommonHeaders(request);
    request.fields['companyDocumentID'] = companyDocumentID;
    request.fields['companyDocumentTypeID'] = companyDocumentTypeID;
    request.fields['updateBy'] = updateBy;
    request.fields['updateByIp'] = updateByIp;
    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddCompanyDocumentModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error Company Document");
    }
  }

  Future<AddEmployeeDocumentModel> Updateempdoc(
      {required String url,
      required String userDocumentID,
      required String documentListID,
      required String updateBy,
      required String verifyStatus,
      required String updateByIp,
      required String panCardCtrl,
      required String aadharCardCtrl,
      required String aadharCardNameCtrl,
      required String expiryDate,
      required bool isExpiry,
      required var filename,
      required dynamic attachment,
      required var filename2,
      required dynamic attachment2,
      bool isMultiPageAadharCard = true}) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));

    await _addFile(request, attachment, filename);
    await _addFile(request, attachment2, filename2);

    if (aadharCardNameCtrl.isNotEmpty && aadharCardCtrl.isNotEmpty) {
      request.fields['nameOnDocument'] = aadharCardNameCtrl;
      request.fields['documentNumber'] = aadharCardCtrl;
      request.fields['isMultiPageAadharCard'] = isMultiPageAadharCard.toString();
    }

    if (panCardCtrl.isNotEmpty) {
      request.fields['documentNumber'] = panCardCtrl;
    }

    if (isExpiry) {
      request.fields['expiryDate'] = expiryDate;
    }

    await applyCommonHeaders(request);

    request.fields['userDocumentID'] = userDocumentID.toString();
    request.fields['documentListID'] = documentListID;

    request.fields['isChangedDocument'] = attachment == null || attachment == "" ? "false" : "true";

    request.fields['isChangedDocument1'] = attachment2 == null || attachment2 == "" ? "false" : "true";

    request.fields['updateBy'] = updateBy;
    request.fields['verifyStatus'] = verifyStatus;
    request.fields['updateByIp'] = updateByIp;

    print(request.fields);

    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddEmployeeDocumentModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error User Document");
    }
  }

  Future<addsignature_Model> addsignature({
    required String url,
    required String userMasterID,
    required String createBy,
    required String createByIp,
    required String filename,
    required dynamic attachment,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
      // Handle case when attachment is null or empty
    } else {
      String attachmentPath;
      if (attachment is File) {
        attachmentPath = attachment.path;
      } else if (attachment is String) {
        attachmentPath = attachment;
      } else {
        throw Exception('Invalid attachment type');
      }

      String ext = attachment.split('.').last.toLowerCase();
      String mimetype = "";

      if (ext == "pdf") {
        mimetype = 'application/pdf';
      } else if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "gif") {
        mimetype = 'image/gif';
      } else if (ext == "doc") {
        mimetype = 'application/msword';
      } else if (ext == "docx") {
        mimetype = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      } else if (ext == "xls") {
        mimetype = 'application/vnd.ms-excel';
      } else if (ext == "xlsx") {
        mimetype = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
      }

      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'signature',
            await File(attachmentPath).readAsBytes(),
            filename: filename.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'signature',
            await File(attachmentPath).readAsBytes(),
            contentType: MediaType.parse(mimetype),
            filename: filename.split("/").last,
          ),
        );
      }
    }

    await applyCommonHeaders(request);
    request.fields['userMasterID'] = userMasterID.toString();
    request.fields['createBy'] = createBy;
    request.fields['createByIp'] = createByIp;
    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return addsignature_Model.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error User addsignature_Model");
    }
  }

  Future<BaseModel> updateSignature({
    required String url,
    required int employeeDigitalSignatureID,
    required String userMasterID,
    required String updateBy,
    required String updateByIp,
    required String filename,
    required dynamic attachment,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      String attachmentPath;
      if (attachment is File) {
        attachmentPath = attachment.path;
      } else if (attachment is String) {
        attachmentPath = attachment;
      } else {
        throw Exception('Invalid attachment type');
      }

      String ext = attachment.split('.').last.toLowerCase();
      String mimetype = "";

      if (ext == "pdf") {
        mimetype = 'application/pdf';
      } else if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "gif") {
        mimetype = 'image/gif';
      } else if (ext == "doc") {
        mimetype = 'application/msword';
      } else if (ext == "docx") {
        mimetype = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      } else if (ext == "xls") {
        mimetype = 'application/vnd.ms-excel';
      } else if (ext == "xlsx") {
        mimetype = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
      }

      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'signature',
            await File(attachmentPath).readAsBytes(),
            filename: filename.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'signature',
            await File(attachmentPath).readAsBytes(),
            contentType: MediaType.parse(mimetype),
            filename: filename.split("/").last,
          ),
        );
      }
    }

    await applyCommonHeaders(request);
    request.fields['employeeDigitalSignatureID'] = employeeDigitalSignatureID.toString();
    request.fields['userMasterID'] = userMasterID.toString();
    request.fields['updateBy'] = updateBy;
    request.fields['updateByIp'] = updateByIp;
    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else {
      customToast("Error Uploading file.");
      throw Exception("Error User UpdateSignatureModel");
    }
  }

  Future<GetEmpReportToUsersModel> getEmpusers(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEmpReportToUsersModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting GetEmpReportToUsersModel");
    }
  }

  Future<AddDepartmentModel> DepartmentList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddDepartmentModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddDepartmentModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting department data");
    }
  }

  Future<ProfileUserListModelForEDITProfilePage> getProfileData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ProfileUserListModelForEDITProfilePage.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ProfileUserListModelForEDITProfilePage.fromJson(timeoutResponse);
    } else {
      throw Exception("Error in adding Data.");
    }
  }

  Future<WorkingLocationModel> getWorkingLocation(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return WorkingLocationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return WorkingLocationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Working Location Data.");
    }
  }

  Future<AddWorkingLocationModel> addWorkingLocation(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddWorkingLocationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddWorkingLocationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Working Location data.");
    }
  }

  Future<DeleteWorkingLocationModel> deleteWorkingLocation(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DeleteWorkingLocationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DeleteWorkingLocationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Working Location data.");
    }
  }

  Future<SelectShiftModel> selectShift(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SelectShiftModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error Getting Shift Data.");
    }
  }

  Future<AddWeekoffPolicyModel> AddWeekOffPolicy(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddWeekoffPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddWeekoffPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error Getting Weekoff Policy Data.");
    }
  }

  Future<EmpAddAttendancePolicyModel> AddAttendancePolicyList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmpAddAttendancePolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmpAddAttendancePolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting department data");
    }
  }

  Future<AddHolidayPolicyModel> SelectHolidayPolicy(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddHolidayPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddHolidayPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error Getting Weekoff Policy Data.");
    }
  }

  Future<SkillsModel> skillsList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SkillsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return SkillsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting skills list");
    }
  }

  Future<AddSkillsModel> addSkillsData(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddSkillsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddSkillsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error Getting Skills Data.");
    }
  }

  Future<RoleMasterModel> roleMaster(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return RoleMasterModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return RoleMasterModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting RoleMasterModel.");
    }
  }

  Future<PMSPolicyModel> getPMSPolicyList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PMSPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PMSPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting penalty type.");
    }
  }

  Future<SelectPerformanceReviewModel> getPerformanceReview(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SelectPerformanceReviewModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return SelectPerformanceReviewModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data");
    }
  }

  Future<ReviewRequestModel> getReviewRequestData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ReviewRequestModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ReviewRequestModel.fromJson(timeoutResponse);
    } else {
      throw Exception('Failed to get response');
    }
  }

  Future<ReviewViewModel> getViewReviewApi(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ReviewViewModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ReviewViewModel.fromJson(timeoutResponse);
    } else {
      throw Exception('Failed to get response');
    }
  }

  Future<GatePassRequestModel> getGatePassReq(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GatePassRequestModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GatePassRequestModel.fromJson(timeoutResponse);
    } else {
      throw Exception('Failed to get response');
    }
  }

  Future downloadPerformanceReview(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return response;
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception('Failed to get response');
    }
  }

  Future<BaseModel> finalSubmit(String url, String body) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error getting data");
    }
  }

  Future<AddPmsModel> addPmsPolicy(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddPmsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return AddPmsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddPmsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error in adding Data.");
    }
  }

  Future<RoleModel> getRoleList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return RoleModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return RoleModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting delete preboard");
    }
  }

  Future<BioMetricSerialNoModel> getBioMetricSerialNo(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BioMetricSerialNoModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BioMetricSerialNoModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting delete preboard");
    }
  }

  Future<PreBoardingFormModel> getPreBoardingForm(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PreBoardingFormModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PreBoardingFormModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting delete preboard");
    }
  }

  Future<FaceVerificationModel> getFaceVerificationList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return FaceVerificationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return FaceVerificationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting TicketModel.");
    }
  }

  Future<SelfieVerificationModel> getSelfieVerificationStatus(String url, String body) async {
    try {
      final response = await http
          .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
          .timeout(const Duration(seconds: 90));
      ApiResponseHandler.handleResponse(response, url: url);
      if (response.statusCode == 200) {
        return SelfieVerificationModel.fromJson(json.decode(response.body));
      } else if (response.statusCode == sessionTimeout) {
        return SelfieVerificationModel.fromJson(timeoutResponse);
      } else {
        return SelfieVerificationModel.fromJson(test);
      }
    } on TimeoutException {
      // Handle timeout exception
      return SelfieVerificationModel.fromJson(selfieTimeout);
    } catch (e) {
      return SelfieVerificationModel.fromJson(selfieTimeout);
    }
  }

  Map<String, dynamic> test = {
    "status": 500,
  };

  Map<String, dynamic> selfieTimeout = {
    "status": 900,
  };

  //Attendance Policy
  Future<ViewAttendancePolicyModel> viewattendancepolicy(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ViewAttendancePolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ViewAttendancePolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Attendance Policy");
    }
  }

  Future<GetEditAttendancePolicyModel> editattendancepolicy(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEditAttendancePolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetEditAttendancePolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Edit Attendance Policy");
    }
  }

  Future<EmployeeGatePassModel> getEmployeeGatePassData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeGatePassModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmployeeGatePassModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Employee gatepass Data.");
    }
  }

  Future<BaseModel> checkInOutGatePass({
    required String url,
    required String empGatePassId,
    required String? time,
    required var filename,
    required var type,
    required attachment,
    required extension,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'attachment');
    }
    request.fields['employeeGatepassId'] = empGatePassId;
    request.fields['time'] = time!;
    request.fields['type'] = type;
    await applyCommonHeaders(request);

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else if (response.statusCode == error) {
      BaseModel msgModel = BaseModel.fromJson(json.decode(responseString));
      errorResponse["message"] = msgModel.message;
      return BaseModel.fromJson(errorResponse);
    } else {
      throw Exception("Error getting check in/out data");
    }
  }

  Map<String, dynamic> errorResponse = {"status": error, "message": 'Error'};

  Future<AddEmployeeGatePassModel> addEmployeeGatePass(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddEmployeeGatePassModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddEmployeeGatePassModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Add Gatepass .");
    }
  }

  Future<AddEmployeeGatePassModel> editEmployeeGatePass(String url, String body) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddEmployeeGatePassModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddEmployeeGatePassModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Add Gatepass .");
    }
  }

  Future<BaseModel> deleteEmployeeGatePass(String url) async {
    final response =
        await Network._delete(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Gatepass Data.");
    }
  }

  Future<MasterWorkingLocationModel> getWorkingLocationList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MasterWorkingLocationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MasterWorkingLocationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting branch list data.");
    }
  }

  Future<RolesMasterModel> getRolesMaster(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return RolesMasterModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return RolesMasterModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data.");
    }
  }

  Future<MasterEditWorkingLocationModel> getEditLocationData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MasterEditWorkingLocationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MasterEditWorkingLocationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Employee gatepass Data.");
    }
  }

  //Employee Tracking
  Future<TrackingEmpList> trackingEmpUserList({required String url, required String body}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return TrackingEmpList.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return TrackingEmpList.fromJson(timeoutResponse);
    } else {
      throw Exception('Error getting Tracking Data');
    }
  }

  Future<GetUserTrackingDetails> userTrackingEmpUserList({required String url}) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetUserTrackingDetails.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetUserTrackingDetails.fromJson(timeoutResponse);
    } else {
      throw Exception('Error getting Tracking Data');
    }
  }

  Future<UserTrackingAdd> addUserTracking({required String url, required String body}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return UserTrackingAdd.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return UserTrackingAdd.fromJson(timeoutResponse);
    } else {
      throw Exception('Error Adding Tracking Data');
    }
  }

  //Hr Leave Type
  Future<HrLeaveTypeModel> hrLeaveTypeListS(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return HrLeaveTypeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return HrLeaveTypeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting HR Leave Type");
    }
  }

  Future<LeaveTypeDropModel> leaveType(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LeaveTypeDropModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LeaveTypeDropModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Leave Type");
    }
  }

  Future<GetHrTypeLeaveModel> getHrLeaveType(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetHrTypeLeaveModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetHrTypeLeaveModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Leave Type");
    }
  }

  //Salary Policy
  Future<SalaryPolicyModel> salaryPolicyList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SalaryPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return SalaryPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Goal Review Request.");
    }
  }

  Future<GetSalaryPolicyModel> getEditSalaryPolicy(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetSalaryPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetSalaryPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error edit data salary policy");
    }
  }

  Future<UserPermissionListModel> userPermissionList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return UserPermissionListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return UserPermissionListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Goal Review Request.");
    }
  }

  Future<BaseModel> updateDivision(String url, String body) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<DivisionListModel> viewDivision(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DivisionListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DivisionListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<BaseModel> deleteDivision(String url) async {
    final response =
        await Network._delete(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<GetDivisionData> getDivisionData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetDivisionData.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetDivisionData.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<UpdateTaskStageModel> getUpdateTaskStageData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return UpdateTaskStageModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return UpdateTaskStageModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<WorkingAreaModel> viewWorkingArea(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return WorkingAreaModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return WorkingAreaModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<GetWorkingAreaDataModel> getWorkingAreaData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetWorkingAreaDataModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetWorkingAreaDataModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<AttendanceLogsModel> getAttendanceLogsData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AttendanceLogsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AttendanceLogsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting report custom fields response");
    }
  }

  //Custom Visit Field
  Future<VisitFieldsModel> getVisitFieldsData(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return VisitFieldsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return VisitFieldsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<CustomerDataModel> getCustomerData(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return CustomerDataModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return CustomerDataModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<AddCustomFieldModel> addVisitCustomField(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddCustomFieldModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddCustomFieldModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<EditCustomFieldModel> getEditFieldDetail(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditCustomFieldModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditCustomFieldModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting report custom fields response");
    }
  }

  //Visit Master Reports
  Future<VisitReportMasterModel> getVisitReportList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return VisitReportMasterModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return VisitReportMasterModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<AddVisitReportModel> addVisitReport(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddVisitReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddVisitReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<VisitReportListModel> getVisitReportsList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return VisitReportListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return VisitReportListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Add Gatepass .");
    }
  }

  //Visit Custom Reports
  Future<visitReportMasterCustomizeModel> getVisitReportsCustomFieldList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return visitReportMasterCustomizeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return visitReportMasterCustomizeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting branch list.");
    }
  }

  Future<AddVisitCustomReport> addVisitReportCustomField(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddVisitCustomReport.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AddVisitCustomReport.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<EditVisitCustomReportModel> getEditVisitReportFieldDetail(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditVisitCustomReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditVisitCustomReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting report custom fields response");
    }
  }

  //
  Future<AnnouncementListModel> announcementList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AnnouncementListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AnnouncementListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<getDataAnnouncementModel> getAnnouncement(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return getDataAnnouncementModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return getDataAnnouncementModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<AddAnnouncementModel> addAnnouncement({
    required String url,
    required var filename,
    required var attachment,
    required String? announcement,
    required String announcementDate,
    required int? companyMasterID,
    required int? branchMasterID,
    required int? departmentId,
    required int? designationId,
    required String gender,
    required String createBy,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'file');
    }

    await applyCommonHeaders(request);
    request.fields['createBy'] = createBy;
    request.fields['announcement'] = announcement ?? '';
    request.fields['announcementDate'] = announcementDate;
    request.fields['companyMasterID'] = companyMasterID.toString();
    request.fields['branchMasterID'] = branchMasterID.toString();
    request.fields['designationId'] = designationId.toString();
    request.fields['departmentId'] = departmentId.toString();
    request.fields['gender'] = gender;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return AddAnnouncementModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return AddAnnouncementModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting TicketUpdatesModel ");
    }
  }

  Future<HrSalaryFieldsModel> hrSalaryFiledsList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return HrSalaryFieldsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return HrSalaryFieldsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<GetMonthDropModel> getMonth(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetMonthDropModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetMonthDropModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<GetPayHeadModel> getPayHead(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetPayHeadModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetPayHeadModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<GetEditDataHrSalaryFieldModel> getDataHrSalaryField(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEditDataHrSalaryFieldModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetEditDataHrSalaryFieldModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<EmpDivisionListModel> empDivision(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmpDivisionListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmpDivisionListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<DivisionDropListModel> empDropListDivision(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DivisionDropListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DivisionDropListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<GetEmpWorkingAreaModel> empDropListWorkingArea(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEmpWorkingAreaModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetEmpWorkingAreaModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<ViewEmpWorkingAreaModel> viewEmpWorkingArea(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ViewEmpWorkingAreaModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ViewEmpWorkingAreaModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<PostAllCoffbyCompanyModel> postAllCoffbyCompany({required String url, required String body}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PostAllCoffbyCompanyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PostAllCoffbyCompanyModel.fromJson(timeoutResponse);
    } else {
      throw Exception('Error postAllCoffbyCompany');
    }
  }

  ///---------------------------------------------------------------------------

  Future<ApproveCoffModel> postApproveCoff({required String url, required String body}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ApproveCoffModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ApproveCoffModel.fromJson(timeoutResponse);
    } else {
      throw Exception('Error Approving');
    }
  }

  //biometric list
  Future<BiometricListModel> biometricListData(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BiometricListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BiometricListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error Getting Biometric Data.");
    }
  }

  Future<PendingAttendanceModel> getPendingAttendance({required String url, required String body}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PendingAttendanceModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PendingAttendanceModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting sentimentAnalysisApi");
    }
  }

  Future<SerialNoModel> getSerialNo(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SerialNoModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return SerialNoModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting serial no list.");
    }
  }

  Future<GetViewEmpLeavePolicyModel> getViewEmpLeavePolicy(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetViewEmpLeavePolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetViewEmpLeavePolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<BaseModel> updateEmpLeavePolicy(String url, String body) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<BaseModel> deleteEmpLeavePolicy(String url) async {
    final response =
        await Network._delete(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<EmployeeLeavePolicyModel> employeeLeaveList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeLeavePolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmployeeLeavePolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception('Error Employee Leave Policy');
    }
  }

  Future<NdaCategoryListModel> ndaCategoryList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return NdaCategoryListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return NdaCategoryListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<EditNdaCategoryModel> editNdaCategory(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditNdaCategoryModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditNdaCategoryModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<EmployeeNdaListModel> employeeNdaList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeNdaListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmployeeNdaListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<NdaCategoryDropModel> ndaCategoryDrop(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return NdaCategoryDropModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return NdaCategoryDropModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<BaseModel> addEmployeeNda({
    required String url,
    required filename,
    required attachment,
    required int? Ndacategoryid,
    required int? userMasterID,
    required String description,
    required String Ndaname,
    required String givendate,
    required String createBy,
    required bool showtoemployee,
    required int? companyMasterID,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'pdf');
    }

    await applyCommonHeaders(request);
    request.fields['Ndacategoryid'] = Ndacategoryid.toString();
    request.fields['userMasterID'] = userMasterID.toString();
    request.fields['description'] = description;
    request.fields['Ndaname'] = Ndaname;
    request.fields['givendate'] = givendate;
    request.fields['showtoemployee'] = showtoemployee.toString();
    request.fields['createBy'] = createBy;
    request.fields['companyMasterID'] = companyMasterID.toString();

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Employee Nda ");
    }
  }

  Future<BaseModel> updateEmployeeNda({
    required String url,
    required filename,
    required attachment,
    required bool fileSelected,
    required int? employeeNdaid,
    required int? Ndacategoryid,
    required int? userMasterID,
    required String description,
    required String Ndaname,
    required String givendate,
    required String updateBy,
    required bool showtoemployee,
    required int? companyMasterID,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (fileSelected) {
      if (attachment == null || attachment == "") {
      } else {
        await _addFile(request, attachment, filename, fieldName: 'pdf');
      }
    }
    await applyCommonHeaders(request);
    request.fields['Ndacategoryid'] = Ndacategoryid.toString();
    request.fields['employeeNdaid'] = employeeNdaid.toString();
    request.fields['userMasterID'] = userMasterID.toString();
    request.fields['description'] = description;
    request.fields['Ndaname'] = Ndaname;
    request.fields['givendate'] = givendate;
    request.fields['showtoemployee'] = showtoemployee.toString();
    request.fields['updateBy'] = updateBy;
    request.fields['companyMasterID'] = companyMasterID.toString();

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Employee Nda ");
    }
  }

  Future<GetEmpNdaModel> getEmpNdaData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEmpNdaModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetEmpNdaModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<InvestmentDeclarationRequestModel> getInvestmentRequest({required String url, required String body}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return InvestmentDeclarationRequestModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return InvestmentDeclarationRequestModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Leave auth name list.");
    }
  }

  Future<HraDeclarationModel> getHrDeclInvestmentRequest({required String url, required String body}) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return HraDeclarationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return HraDeclarationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response.");
    }
  }

  Future<MyIncomeTaxRegimeModel> getMyIncomeTaxRegime(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MyIncomeTaxRegimeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MyIncomeTaxRegimeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting penalty type.");
    }
  }

  Future<FinancialYearModel> getFinancialYear(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return FinancialYearModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return FinancialYearModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting penalty type.");
    }
  }

//Employee Tax Regime
  Future<UserRegimeModel> getUserRegime(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return UserRegimeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return UserRegimeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting penalty type.");
    }
  }

  Future<EditEmpRegimeModel> getEditEmployeeTaxRegime(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditEmpRegimeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditEmpRegimeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting penalty type.");
    }
  }

  Future<BaseModel> editEmployeeRegime(String url, String body) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting EditTicketModel.");
    }
  }

  Future<BaseModel> deleteEmployeeTaxRegime(String url) async {
    final response =
        await Network._delete(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Gatepass Data.");
    }
  }

  Future<OptionalAttendanceModel> getOptionalHoliday(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return OptionalAttendanceModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return OptionalAttendanceModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Data.");
    }
  }

  Future<MailSetupModel> getMailsetupData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MailSetupModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MailSetupModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<SendTestMailModel> addMailSetup(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SendTestMailModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return SendTestMailModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<NotificationSetupListModel> notificationList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return NotificationSetupListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return NotificationSetupListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<GetEditNotificationSetupModel> getEditNotificationSetup(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEditNotificationSetupModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetEditNotificationSetupModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<BaseModel> updateNotification(String url, String body) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<MailTemplateListModel> mailTemplateList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MailTemplateListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MailTemplateListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<MailTemplateTypeModel> mailTemplateType(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MailTemplateTypeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MailTemplateTypeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<DataBaseFieldModel> dataBaseFields(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DataBaseFieldModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DataBaseFieldModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<GetMailTemplateDataModel> editMailTempData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetMailTemplateDataModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetMailTemplateDataModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<LetterTemplateListModel> letterTemplateList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LetterTemplateListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LetterTemplateListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<LetterTemplateTypeModel> letterTemplateType(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LetterTemplateTypeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LetterTemplateTypeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<DataBaseFieldLetterTempModel> letterTempDataField(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DataBaseFieldLetterTempModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DataBaseFieldLetterTempModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<GetLetterTemplateDataModel> getLetterTemplate(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetLetterTemplateDataModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetLetterTemplateDataModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<BaseModel> addLetterTemplate({
    required String url,
    required filename,
    required attachment,
    required int? companyMasterID,
    required int? letterTypeID,
    required String letter,
    required String createBy,
    required String letterhead,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));

    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'path');
    }

    await applyCommonHeaders(request);
    request.fields['companyMasterID'] = companyMasterID.toString();
    request.fields['letterTypeID'] = letterTypeID.toString();
    request.fields['letter'] = letter;
    request.fields['createBy'] = createBy;
    request.fields['letterhead'] = letterhead;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Employee Nda ");
    }
  }

  Future<BaseModel> updateLetterTemplate({
    required String url,
    required filename,
    required attachment,
    required bool fileSelected,
    required int? companyMasterID,
    required int? letterTemplateID,
    required int? letterTypeID,
    required String letter,
    required String updateBy,
    required String letterhead,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (fileSelected) {
      if (attachment == null || attachment == "") {
      } else {
        await _addFile(request, attachment, filename, fieldName: 'path');
      }
    }

    await applyCommonHeaders(request);
    request.fields['companyMasterID'] = companyMasterID.toString();
    request.fields['letterTemplateID'] = letterTemplateID.toString();
    request.fields['letterTypeID'] = letterTypeID.toString();
    request.fields['letter'] = letter;
    request.fields['updateBy'] = updateBy;
    request.fields['letterhead'] = letterhead;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Employee Nda ");
    }
  }

  Future<OfferLetterListModel> offerLetterList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return OfferLetterListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return OfferLetterListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<GetOfferLetterDataModel> getOffeerLetter(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetOfferLetterDataModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetOfferLetterDataModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<UpdateJoiningLetterDataModel> getJoiningLetter(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return UpdateJoiningLetterDataModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return UpdateJoiningLetterDataModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<LeaveCancellationListModel> leaveCancellationList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return LeaveCancellationListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return LeaveCancellationListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  //   Pms goal

  Future<ListGoalsPmsModel> pmsGoalsList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ListGoalsPmsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ListGoalsPmsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Pms Goals List.");
    }
  }

//   pms goals settings

  Future<GoalSettingsModel> goalSettings(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GoalSettingsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GoalSettingsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error Goals Settings");
    }
  }

  Future<BaseModel> addPmsGoal(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 404) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 500) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting advance.");
    }
  }

  Future<BaseModel> deletePmsGoal(String url) async {
    final response =
        await Network._delete(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Delete goal.");
    }
  }

  Future<EditPmsGoalModel> editPmsGoal(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditPmsGoalModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditPmsGoalModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Delete goal.");
    }
  }

  Future<BaseModel> updatePmsGoal(String url, String body) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200 ||
        response.statusCode == 500 ||
        response.statusCode == 400 ||
        response.statusCode == 401) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Update Goal.");
    }
  }

  Future downloadPmsGoal(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return response;
    } else if (response.statusCode == sessionTimeout) {
      return MoreInfoModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting gate pass response.");
    }
  }

  // emp goal

  Future<EmployeeGoalListModel> empGoalsList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeGoalListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return EmployeeGoalListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmployeeGoalListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Emp Goal.");
    }
  }

  Future<EditEmpGoalModel> editEmpGoal(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditEmpGoalModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return EditEmpGoalModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditEmpGoalModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Edit Emp Goal.");
    }
  }

  Future<GoalSettingsListModel> goalSettingList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GoalSettingsListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return GoalSettingsListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GoalSettingsListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Goal settings.");
    }
  }

  Future<EditGoalSettingsModel> editGoalSetting(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditGoalSettingsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return EditGoalSettingsModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditGoalSettingsModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Edit Goal setting.");
    }
  }

  Future<KraListModel> kraList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return KraListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return KraListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return KraListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting KRA List.");
    }
  }

  Future<KpiListModel> kpiList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return KpiListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return KpiListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return KpiListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting KPI List.");
    }
  }

  Future<GoalReviewModel> goalReviewList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GoalReviewModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return GoalReviewModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GoalReviewModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Goal Review.");
    }
  }

  Future<EmployeeGoalModel> employeeGoal(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeGoalModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return EmployeeGoalModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmployeeGoalModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Emp Goal.");
    }
  }

  Future<GetEmpReviewModel> getEmpReview(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetEmpReviewModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return GetEmpReviewModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetEmpReviewModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Get Emp Review.");
    }
  }

  Future<EditPmsPolicyModel> editPmsPolicy(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditPmsPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return EditPmsPolicyModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditPmsPolicyModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting edit pms policy.");
    }
  }

  Future<ExpenseReportListModel> expenseReportList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ExpenseReportListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ExpenseReportListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Expense Report .");
    }
  }

  Future<SalaryRegisterListModel> salaryRegisterList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SalaryRegisterListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return SalaryRegisterListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Salary Register List .");
    }
  }

  Future<IdCardModel> getIDCardModel(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return IdCardModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return IdCardModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data.");
    }
  }

  Future<TrackingReportModel> trackingReport(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return TrackingReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return TrackingReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Trecking Report .");
    }
  }

  Future<EmpWiseSalaryListModel> monthlyAttendanceList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmpWiseSalaryListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmpWiseSalaryListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Emp Wise Salary List.");
    }
  }

  Future<UserListDateMonthWiseModel> dateWiseUserList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return UserListDateMonthWiseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return UserListDateMonthWiseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting User List Date Month Wise.");
    }
  }

  Future<FormDAttendanceRegisterModel> fromDAttendanceRegisterList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return FormDAttendanceRegisterModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return FormDAttendanceRegisterModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Form D Attendance Ragister");
    }
  }

  Future<FormXVIMusterRollModel> formXVIMusterRollList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return FormXVIMusterRollModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return FormXVIMusterRollModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Form XVI Muster Roll List");
    }
  }

  Future<EmpIdCardModel> empIdCard(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmpIdCardModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmpIdCardModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting id card.");
    }
  }

  Future<AdvanceReportModel> advanceReportList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AdvanceReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AdvanceReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Overtime Applicable Report");
    }
  }

  Future<AssetReportCategoryModel> assetReportCategoryList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AssetReportCategoryModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AssetReportCategoryModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Report");
    }
  }

  Future<AssetReportModel> assetReportList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AssetReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AssetReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting  Report");
    }
  }

  Future<DepositReportModel> depositReportList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return DepositReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return DepositReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Report");
    }
  }

  Future<CTCMasterReportModel> ctcMasterReportList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return CTCMasterReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return CTCMasterReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting  Report");
    }
  }

  Future<ESICReportModel> esicReportList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ESICReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ESICReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting  Report");
    }
  }

  Future<NDAReportModel> ndaReportList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return NDAReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return NDAReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting  Report");
    }
  }

  Future<MyInsentiveModel> myInsentiveList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MyInsentiveModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MyInsentiveModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting .");
    }
  }

  Future<PfReportModel> pfReport(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PfReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PfReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting .");
    }
  }

  Future<VisitSummaryReportModel> visitSummaryReport(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return VisitSummaryReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return VisitSummaryReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting .");
    }
  }

  Future<PenaltyReportModel> penaltyReport(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PenaltyReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PenaltyReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting .");
    }
  }

  Future<HourlyReportModel> downloadPdfSalaryHourlyReport(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return HourlyReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return HourlyReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting download.");
    }
  }

//   pms new

  Future<ReviewFormModel> reviewFormList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ReviewFormModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ReviewFormModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<EditReviewFormModel> editReviewForm(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditReviewFormModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditReviewFormModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<PerformanceReviewListModel> performanceReviewList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return PerformanceReviewListModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return PerformanceReviewListModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<EditPerformanceReviewModel> editPerformanceReview(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditPerformanceReviewModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditPerformanceReviewModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<SetPerformanceReviewModel> setPerformanceReviewList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SetPerformanceReviewModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return SetPerformanceReviewModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<EditSetPerfomanceReviewModel> editSetPerformance(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditSetPerfomanceReviewModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditSetPerfomanceReviewModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<MyPayModel> myPayList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MyPayModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MyPayModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting .");
    }
  }

  Future<AutoMailModel> autoMailList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return AutoMailModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return AutoMailModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<BaseModel> getDelete(String url) async {
    final response =
        await Network._delete(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<EditAutoMailModel> getEditAutoMailData(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditAutoMailModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditAutoMailModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting edit .");
    }
  }

  Future<BaseModel> updateAutoMailData(String url, String body) async {
    final response = await http
        .put(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<ContractorModel> contractorList(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ContractorModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ContractorModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting response");
    }
  }

  Future<EditContractorModel> editContractor(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));

    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditContractorModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditContractorModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting edit .");
    }
  }

  Future<OverTImeEmp_Model> OvertimeEMP(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return OverTImeEmp_Model.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return OverTImeEmp_Model.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting overtime EMP.");
    }
  }

  // overtime req list
  Future<ShowOvertimeData_Model> ShowOvertime(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ShowOvertimeData_Model.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ShowOvertimeData_Model.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting overtime EMP.");
    }
  }

  Future<EmployeeRentedResidenceModel> getEmployeeRentedResidence(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EmployeeRentedResidenceModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EmployeeRentedResidenceModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting data.");
    }
  }

  // overtime req list
  Future<OvertimeReqList_Model> Overtimereq(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return OvertimeReqList_Model.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return OvertimeReqList_Model.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting over time list.");
    }
  }

  Future<OverTimeReportModel> overtimeReportList(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return OverTimeReportModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return OverTimeReportModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<UserwiseOvertimeModel> userwiseOvertime(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders())
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return UserwiseOvertimeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return UserwiseOvertimeModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<EditEmpAuthorizationModel> editEmpAuth(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return EditEmpAuthorizationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditEmpAuthorizationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<GetResignationModel> getResignation(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return GetResignationModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GetResignationModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<SalaryStructureModel> salaryStruture(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return SalaryStructureModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return SalaryStructureModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<BaseModel> addEmpJoiningRequest({
    required String url,
    var filename,
    var attachment,
    var aadharFileName,
    var aadharAttachment,
    var aadharFileName2,
    var aadharAttachment2,
    var panFileName,
    var panAttachment,
    var licenseFileName,
    var candidateSignature,
    var licenseAttachment,
    var passbookFileName,
    var passbookAttachment,
    var declarationFileName,
    var declarationAttachment,
    required String userMasterID,
    required String firstName,
    required String middleName,
    required String lastName,
    required int companyMasterID,
    required String skillCategory,
    required int branchMasterID,
    required int departmentId,
    required int designationId,
    required int bankMasterID,
    required String mobileNumber,
    required String dateOfJoining,
    required String gender,
    required dynamic nestedbody,
    required String createBy,
    String? aadharNumber,
    String? nameAsAAdhar,
    int? presentAddressCityID,
    int? permenetAddressCityID,
    String? presentAddress,
    String? permenetAddress,
    String? candidateRemark,
    String? dob,
    String? maratialStatus,
    String? panCardNo,
    String? shirtSize,
    String? pantSize,
    String? shoesSize,
    String? salary,
    String? bankAccountNumber,
    String? IFSCNumber,
    String? ESICNumber,
    String? uanNumber,
    String? createByIp,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment != null && attachment != "") {
      String ext = attachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      }

      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'photo',
            File(attachment.path.toString()).readAsBytesSync(),
            filename: filename.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'photo',
            File(attachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: filename.split("/").last,
          ),
        );
      }
    }
    if (aadharAttachment != null && aadharAttachment != "") {
      String ext = aadharAttachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }
      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'aadharCardPhoto',
            File(aadharAttachment.path.toString()).readAsBytesSync(),
            filename: aadharFileName.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'aadharCardPhoto',
            File(aadharAttachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: aadharFileName.split("/").last,
          ),
        );
      }
    }

    if (aadharAttachment2 != null && aadharAttachment2 != "") {
      String ext = aadharAttachment2.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }
      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'aadharCardPhoto1',
            File(aadharAttachment2.path.toString()).readAsBytesSync(),
            filename: aadharFileName2.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'aadharCardPhoto1',
            File(aadharAttachment2.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: aadharFileName2.split("/").last,
          ),
        );
      }
    }

    if (panAttachment != null && panAttachment != "") {
      String ext = panAttachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }
      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'panCardPhoto',
            File(panAttachment.path.toString()).readAsBytesSync(),
            filename: panFileName.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'panCardPhoto',
            File(panAttachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: panFileName.split("/").last,
          ),
        );
      }
    }
    if (licenseAttachment != null && licenseAttachment != "") {
      String ext = licenseAttachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }
      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'drivingLicensePhoto',
            File(licenseAttachment.path.toString()).readAsBytesSync(),
            filename: licenseFileName.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'drivingLicensePhoto',
            File(licenseAttachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: licenseFileName.split("/").last,
          ),
        );
      }
    }
    if (passbookAttachment != null && passbookAttachment != "") {
      String ext = passbookAttachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }
      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'bankPassbookPhoto',
            File(passbookAttachment.path.toString()).readAsBytesSync(),
            filename: passbookFileName.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'bankPassbookPhoto',
            File(passbookAttachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: passbookFileName.split("/").last,
          ),
        );
      }
    }
    if (declarationAttachment != null && declarationAttachment != "") {
      String ext = declarationAttachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }
      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'declarationFormPhoto',
            File(declarationAttachment.path.toString()).readAsBytesSync(),
            filename: declarationFileName.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'declarationFormPhoto',
            File(declarationAttachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: declarationFileName.split("/").last,
          ),
        );
      }
    }

    await applyCommonHeaders(request);
    request.fields['userMasterID'] = userMasterID;
    request.fields['firstName'] = firstName;
    request.fields['middleName'] = middleName;
    request.fields['lastName'] = lastName;
    request.fields['companyMasterID'] = companyMasterID.toString();
    request.fields['skillCategory'] = skillCategory;
    request.fields['branchMasterID'] = branchMasterID.toString();
    request.fields['designationId'] = designationId.toString();
    request.fields['departmentId'] = departmentId.toString();
    request.fields['bankMasterID'] = bankMasterID.toString();
    request.fields['mobileNumber'] = mobileNumber;
    request.fields['aadharNumber'] = aadharNumber ?? "";
    request.fields['dateOfJoining'] = dateOfJoining;
    if (aadharAttachment2 == null && aadharFileName2 != null) {
      request.fields['isMultiPageAadharCard'] = "true";
    }
    request.fields['nameAsAAdhar'] = nameAsAAdhar ?? "";
    request.fields['presentAddressCityID'] = presentAddressCityID.toString();
    request.fields['permenetAddressCityID'] = permenetAddressCityID.toString();
    request.fields['presentAddress'] = presentAddress ?? "";
    request.fields['permenetAddress'] = permenetAddress ?? "";
    request.fields['dob'] = dob ?? "";
    request.fields['maratialStatus'] = maratialStatus ?? "";
    request.fields['gender'] = gender;
    request.fields['panCardNo'] = panCardNo ?? "";
    request.fields['shirtSize'] = shirtSize.toString();
    request.fields['pantSize'] = pantSize.toString();
    request.fields['shoesSize'] = shoesSize.toString();
    request.fields['salary'] = salary.toString();
    request.fields['bankAccountNumber'] = bankAccountNumber ?? "";
    request.fields['IFSCNumber'] = IFSCNumber ?? "";
    request.fields['ESICNumber'] = ESICNumber ?? "";
    request.fields['uanNumber'] = uanNumber ?? "";
    request.fields['nestedbody'] = nestedbody ?? "";
    request.fields['remarks'] = candidateRemark ?? '';
    request.fields['candidateSignature'] = candidateSignature ?? "";

    request.fields['createBy'] = createBy;
    request.fields['createByIp'] = createByIp ?? "";

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Model ");
    }
  }

  Future<BaseModel> updateEmpJoiningRequest({
    required String url,
    var filename,
    var attachment,
    var aadharFileName,
    var aadharAttachment,
    var aadharFileName2,
    var aadharAttachment2,
    var panFileName,
    var panAttachment,
    var licenseFileName,
    var candidateSignature,
    var licenseAttachment,
    var passbookFileName,
    var passbookAttachment,
    var declarationFileName,
    var declarationAttachment,
    required bool fileSelected,
    required bool passbookFileSelected,
    required bool declarationFileSelected,
    required bool aadharFileSelected,
    required bool aadharFileSelected2,
    required bool panFileSelected,
    required bool licenseFileSelected,
    required int employeeJoiningRequestID,
    required String userMasterID,
    required String firstName,
    required String middleName,
    required String lastName,
    required int companyMasterID,
    required String skillCategory,
    required int branchMasterID,
    required int departmentId,
    required int designationId,
    required int bankMasterID,
    required String mobileNumber,
    required String dateOfJoining,
    required String gender,
    required dynamic nestedbody,
    required String updateBy,
    String? aadharNumber,
    String? nameAsAAdhar,
    int? presentAddressCityID,
    int? permenetAddressCityID,
    String? presentAddress,
    String? permenetAddress,
    String? candidateRemark,
    String? dob,
    String? maratialStatus,
    String? panCardNo,
    String? shirtSize,
    String? pantSize,
    String? shoesSize,
    String? salary,
    String? bankAccountNumber,
    String? IFSCNumber,
    String? ESICNumber,
    String? uanNumber,
    String? updateByIp,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (fileSelected == true && attachment != null && attachment != "") {
      String ext = attachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      }
      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'photo',
            File(attachment.path.toString()).readAsBytesSync(),
            filename: filename.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'photo',
            File(attachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: filename.split("/").last,
          ),
        );
      }
    }

    if (aadharFileSelected == true && aadharAttachment != null && aadharAttachment != "") {
      String ext = aadharAttachment.path.toString().split('.').last.toLowerCase();
      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }
      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'aadharCardPhoto',
            File(aadharAttachment.path.toString()).readAsBytesSync(),
            filename: aadharFileName.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'aadharCardPhoto',
            File(aadharAttachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: aadharFileName.split("/").last,
          ),
        );
      }
    }

    if (aadharFileSelected2 == true && aadharAttachment2 != null && aadharAttachment2 != "") {
      String ext = aadharAttachment2.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }
      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'aadharCardPhoto1',
            File(aadharAttachment2.path.toString()).readAsBytesSync(),
            filename: aadharFileName2.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'aadharCardPhoto1',
            File(aadharAttachment2.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: aadharFileName2.split("/").last,
          ),
        );
      }
    }

    if (panFileSelected == true && panAttachment != null && panAttachment != "") {
      String ext = panAttachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }
      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'panCardPhoto',
            File(panAttachment.path.toString()).readAsBytesSync(),
            filename: panFileName.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'panCardPhoto',
            File(panAttachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: panFileName.split("/").last,
          ),
        );
      }
    }
    if (licenseFileSelected == true && licenseAttachment != null && licenseAttachment != "") {
      String ext = licenseAttachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }

      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'drivingLicensePhoto',
            File(licenseAttachment.path.toString()).readAsBytesSync(),
            filename: licenseFileName.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'drivingLicensePhoto',
            File(licenseAttachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: licenseFileName.split("/").last,
          ),
        );
      }
    }
    if (passbookFileSelected == true && passbookAttachment != null && passbookAttachment != "") {
      String ext = passbookAttachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }

      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'bankPassbookPhoto',
            File(passbookAttachment.path.toString()).readAsBytesSync(),
            filename: passbookFileName.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'bankPassbookPhoto',
            File(passbookAttachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: passbookFileName.split("/").last,
          ),
        );
      }
    }
    if (declarationFileSelected == true && declarationAttachment != null && declarationAttachment != "") {
      String ext = declarationAttachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      } else if (ext == "pdf") {
        mimetype = 'application/pdf';
      }

      if (mimetype == "") {
        request.files.add(
          http.MultipartFile.fromBytes(
            'declarationFormPhoto',
            File(declarationAttachment.path.toString()).readAsBytesSync(),
            filename: declarationFileName.split("/").last,
          ),
        );
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'declarationFormPhoto',
            File(declarationAttachment.path.toString()).readAsBytesSync(),
            contentType: MediaType.parse(mimetype),
            filename: declarationFileName.split("/").last,
          ),
        );
      }
    }

    await applyCommonHeaders(request);
    request.fields['userMasterID'] = userMasterID;
    request.fields['employeeJoiningRequestID'] = employeeJoiningRequestID.toString();
    request.fields['firstName'] = firstName;
    request.fields['middleName'] = middleName;
    request.fields['lastName'] = lastName;
    request.fields['companyMasterID'] = companyMasterID.toString();
    request.fields['skillCategory'] = skillCategory;
    request.fields['branchMasterID'] = branchMasterID.toString();
    request.fields['designationId'] = designationId.toString();
    request.fields['departmentId'] = departmentId.toString();
    request.fields['bankMasterID'] = bankMasterID.toString();
    request.fields['mobileNumber'] = mobileNumber;
    request.fields['aadharNumber'] = aadharNumber ?? "";
    request.fields['dateOfJoining'] = dateOfJoining;

    if (aadharAttachment2 == null && aadharFileName2 != null) {
      request.fields['isMultiPageAadharCard'] = "true";
      request.fields['aadharCardPhoto1'] = aadharFileName2;
    } else {
      request.fields['isMultiPageAadharCard'] = "true";
    }

    if (aadharAttachment == null && aadharFileName != null) {
      request.fields['aadharCardPhoto'] = aadharFileName;
    }

    request.fields['nameAsAAdhar'] = nameAsAAdhar ?? "";
    request.fields['presentAddressCityID'] = presentAddressCityID.toString();
    request.fields['permenetAddressCityID'] = permenetAddressCityID.toString();
    request.fields['presentAddress'] = presentAddress ?? "";
    request.fields['permenetAddress'] = permenetAddress ?? "";
    request.fields['dob'] = dob ?? "";
    request.fields['maratialStatus'] = maratialStatus ?? "";
    request.fields['gender'] = gender;
    request.fields['panCardNo'] = panCardNo ?? "";
    request.fields['shirtSize'] = shirtSize.toString();
    request.fields['pantSize'] = pantSize.toString();
    request.fields['shoesSize'] = shoesSize.toString();
    request.fields['salary'] = salary.toString();
    request.fields['bankAccountNumber'] = bankAccountNumber ?? "";
    request.fields['IFSCNumber'] = IFSCNumber ?? "";
    request.fields['candidateSignature'] = candidateSignature ?? "";
    request.fields['ESICNumber'] = ESICNumber ?? "";
    request.fields['uanNumber'] = uanNumber ?? "";
    request.fields['nestedbody'] = nestedbody;
    request.fields['remarks'] = candidateRemark ?? '';
    request.fields['updateBy'] = updateBy;
    request.fields['updateByIp'] = updateByIp ?? "";
    print(request.fields);
    var response = await request.send();

    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Model ");
    }
  }

  Future<BaseModel> applyResignation({
    required String url,
    required var attachment,
    required var filename,
    required String userMasterID,
    required String resigantionReasonID,
    required String employeeComment,
    required String appliedDate,
    required String lastWorkingdate,
    required String preferredLWDate,
    required String noticePeriod,
    required String createBy,
    required String createByIp,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      await _addFile(request, attachment, filename, fieldName: 'attachment');
    }
    await applyCommonHeaders(request);
    request.fields['createBy'] = createBy;
    request.fields['resigantionReasonID'] = resigantionReasonID;
    request.fields['employeeComment'] = employeeComment;
    request.fields['appliedDate'] = appliedDate;
    request.fields['lastworkingdate'] = lastWorkingdate;
    request.fields['preferredLWDate'] = preferredLWDate;
    request.fields['userMasterID'] = userMasterID;
    request.fields['noticeperiod'] = noticePeriod;
    if (createByIp.isNotEmpty) {
      request.fields['createByIp'] = createByIp;
    }

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<BaseModel> updateResignation({
    required String url,
    required var attachment,
    required var filename,
    required String employeeComment,
    required String resigantionReasonID,
    required String preferredLWDate,
    required bool isChangeFile,
    String? appliedDate,
    String? lastworkingdate,
    String? updateBy,
  }) async {
    var request = http.MultipartRequest('PUT', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      if (isChangeFile) {
        await _addFile(request, attachment, filename, fieldName: 'attachment');
      } else {
        request.fields['attachment'] = '';
      }
    }
    await applyCommonHeaders(request);
    request.fields['employeeComment'] = employeeComment;
    request.fields['preferredLWDate'] = preferredLWDate;
    request.fields['resigantionReasonID'] = resigantionReasonID;
    if (appliedDate != null && appliedDate.isNotEmpty) {
      request.fields['appliedDate'] = appliedDate;
    }
    if (lastworkingdate != null && lastworkingdate.isNotEmpty) {
      request.fields['lastworkingdate'] = lastworkingdate;
    }
    if (updateBy != null && updateBy.isNotEmpty) {
      request.fields['updateBy'] = updateBy;
    }

    print("Req : ${request.fields}");
    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting");
    }
  }

  Future<BaseModel> addEditBiometricUser({
    required String url,
    required var filename,
    required var attachment,
    required extension,
    required String biometricUserSerialNo,
    required String createBy,
    required String isAdmin,
    required String firstName,
    required String lastName,
    required String serverIp,
    required bool isAdd,
    String? enrollId,
    bool? removeFile,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    if (attachment == null || attachment == "") {
    } else {
      String ext = attachment.path.toString().split('.').last.toLowerCase();

      String mimetype = "";

      if (ext == "jpeg") {
        mimetype = 'image/jpeg';
      } else if (ext == "jpg") {
        mimetype = 'image/jpeg';
      } else if (ext == "png") {
        mimetype = 'image/png';
      }
      if (isAdd == false) {
        if (removeFile == true) {
          if (mimetype == "") {
            print("Called 1");
            request.files.add(
              http.MultipartFile.fromBytes('face', File(attachment.path.toString()).readAsBytesSync(),
                  filename: filename.split("/").last),
            );
          } else {
            print("Called 2");
            request.files.add(
              http.MultipartFile.fromBytes('face', File(attachment.path.toString()).readAsBytesSync(),
                  contentType: MediaType.parse(mimetype), filename: filename.split("/").last),
            );
          }
        } else {
          request.fields['face'] == '';
        }
      } else {
        if (mimetype == "") {
          request.files.add(
            http.MultipartFile.fromBytes('face', File(attachment.path.toString()).readAsBytesSync(),
                filename: filename.split("/").last),
          );
        } else {
          request.files.add(
            http.MultipartFile.fromBytes('face', File(attachment.path.toString()).readAsBytesSync(),
                contentType: MediaType.parse(mimetype), filename: filename.split("/").last),
          );
        }
      }
    }

    await applyCommonHeaders(request);
    request.fields['biometricUserSerialNo'] = biometricUserSerialNo;
    request.fields['isAdmin'] = isAdmin;
    request.fields['firstName'] = firstName;
    request.fields['lastName'] = lastName;
    request.fields['serverIp'] = serverIp;
    if (!isAdd) {
      request.fields['enrollid'] = enrollId!;
      request.fields['updateBy'] = createBy;
    } else {
      request.fields['createBy'] = createBy;
    }

    print("Requestttt : ${request.fields}");
    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error getting Model ");
    }
  }

  Future<EditAttendanceCorrectionModel> editAttendanceCorrection(String url) async {
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      print(response.body);
      return EditAttendanceCorrectionModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 400) {
      return EditAttendanceCorrectionModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return EditAttendanceCorrectionModel.fromJson(timeoutResponse);
    } else {
      throw Exception("Error in  Data.");
    }
  }

  Future<BaseModel> updateOrgDocument({
    required String url,
    required String companyMasterID,
    required String organizationDocumentID,
    required String expireDate,
    required String documentName,
    required String description,
    required var attachment,
    required var filename,
    required String isExpireDate,
  }) async {
    var request = http.MultipartRequest('PUT', Uri.parse(url));
    if (attachment == null || attachment == "") {
      request.fields['attachment'] = filename;
    } else {
      await _addFile(request, attachment, filename, fieldName: 'attachment');
    }

    await applyCommonHeaders(request);
    request.fields['companyMasterID'] = companyMasterID;
    request.fields['organizationDocumentID'] = organizationDocumentID;
    request.fields['expireDate'] = expireDate;
    request.fields['documentName'] = documentName;
    request.fields['description'] = description;
    request.fields['isExpireDate'] = isExpireDate;

    var response = await request.send();
    var responseString = await response.stream.bytesToString();
    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else if (response.statusCode == sessionTimeout) {
      return BaseModel.fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  static Future<T> multipartRequest<T>({
    required String url,
    required Map<String, String> fields,
    required T Function(Map<String, dynamic>) fromJson,
    File? attachment,
    String? filename,
    String fileFieldName = 'attachment',
    bool sendFileNameOnlyIfNoFile = true,
    String httpMethod = "POST",
  }) async {
    try {
      final authToken = await getAuthToken();

      var request = http.MultipartRequest(httpMethod, Uri.parse(url));
      await applyCommonHeaders(request);

      // Add fields
      request.fields.addAll(fields);

      // Add file if provided
      if (attachment != null && attachment.path.isNotEmpty) {
        final path = attachment.path;
        final ext = path.split('.').last.toLowerCase();

        String? mimeType;
        switch (ext) {
          case "pdf":
            mimeType = 'application/pdf';
            break;
          case "jpeg":
          case "jpg":
            mimeType = 'image/jpeg';
            break;
          case "png":
            mimeType = 'image/png';
            break;
          case "gif":
            mimeType = 'image/gif';
            break;
          case "doc":
            mimeType = 'application/msword';
            break;
          case "docx":
            mimeType = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
            break;
          case "xls":
            mimeType = 'application/vnd.ms-excel';
            break;
          case "xlsx":
            mimeType = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
            break;
        }

        request.files.add(
          http.MultipartFile.fromBytes(
            fileFieldName,
            await attachment.readAsBytes(),
            filename: filename ?? path.split('/').last,
            contentType: mimeType != null ? MediaType.parse(mimeType) : null,
          ),
        );
      }
      // Optionally send filename without file
      else if (sendFileNameOnlyIfNoFile && filename != null) {
        request.fields[fileFieldName] = filename;
      }

      // Send request
      var response = await request.send();
      var responseString = await response.stream.bytesToString();
      debugPrint(request.fields.toString());
      ApiResponseHandler.handleStreamedResponse(response, url: url);
      if (response.statusCode == 200) {
        return fromJson(json.decode(responseString));
      } else if (response.statusCode == sessionTimeout) {
        return fromJson(timeoutResponse);
      } else {
        throw Exception(AppColors.baseError);
      }
    } on HandshakeException catch (_) {
      throw Exception(AppColors.connectError);
    } on SocketException catch (_) {
      throw Exception(AppColors.connectError);
    } on TimeoutException catch (_) {
      throw Exception(AppColors.connectError);
    } catch (_) {
      throw Exception(AppColors.baseError);
    }
  }

  static Future<T> commonMultipartVisitRequest<T>({
    required String url,
    required Map<String, String> fields,
    required T Function(Map<String, dynamic>) fromJson,
    File? attachment,
    String? filename,
    required bool isCheckIn,
    Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
    String httpMethod = "POST",
  }) async {
    try {
      var request = http.MultipartRequest(httpMethod, Uri.parse(url));
      await applyCommonHeaders(request);

      // Add fields
      request.fields.addAll(fields);

      // Add file if provided
      if (attachment != null && attachment.path.isNotEmpty) {
        final path = attachment.path;
        final ext = path.split('.').last.toLowerCase();

        String? mimetype;
        switch (ext) {
          case "pdf":
            mimetype = 'application/pdf';
            break;
          case "jpeg":
          case "jpg":
            mimetype = 'image/jpeg';
            break;
          case "png":
            mimetype = 'image/png';
            break;
          case "gif":
            mimetype = 'image/gif';
            break;
          case "doc":
            mimetype = 'application/msword';
            break;
          case "docx":
            mimetype = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
            break;
          case "xls":
            mimetype = 'application/vnd.ms-excel';
            break;
          case "xlsx":
            mimetype = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
            break;
        }

        request.files.add(
          http.MultipartFile.fromBytes(
            isCheckIn == true ? "checkInAttachment" : 'checkOutAttachment',
            await attachment.readAsBytes(),
            filename: filename ?? path.split("/").last,
            contentType: mimetype != null ? MediaType.parse(mimetype) : null,
          ),
        );
      }

      // Send request
      var response = await request.send();
      var responseString = await response.stream.bytesToString();
      debugPrint(request.fields.toString());
      ApiResponseHandler.handleStreamedResponse(response, url: url);
      if (response.statusCode == 200) {
        return fromJson(json.decode(responseString));
      } else if (response.statusCode == sessionTimeout) {
        return fromJson(timeoutResponse);
      } else {
        throw Exception(AppColors.baseError);
      }
    } on HandshakeException catch (_) {
      throw Exception(AppColors.connectError);
    } on SocketException catch (_) {
      throw Exception(AppColors.connectError);
    } on TimeoutException catch (_) {
      throw Exception(AppColors.connectError);
    } catch (_) {
      throw Exception(AppColors.baseError);
    }
  }

  // Multipart request for family with Aadhaar photos and relative photo
  static Future<T> familyMultipartRequest<T>({
    required String url,
    required Map<String, String> fields,
    required T Function(Map<String, dynamic>) fromJson,
    File? aadhaarFront,
    File? aadhaarBack,
    File? relationAttachment,
    Map<String, dynamic> timeoutResponse = const {"status": sessionTimeout},
    String httpMethod = "POST",
  }) async {
    try {
      var request = http.MultipartRequest(httpMethod, Uri.parse(url));
      await applyCommonHeaders(request);

      // Add fields
      request.fields.addAll(fields);

      // Add Relative photo (relationAttachment) if provided
      if (relationAttachment != null && relationAttachment.path.isNotEmpty) {
        final path = relationAttachment.path;
        final ext = path.split('.').last.toLowerCase();

        String? mimetype;
        switch (ext) {
          case "pdf":
            mimetype = 'application/pdf';
            break;
          case "jpeg":
          case "jpg":
            mimetype = 'image/jpeg';
            break;
          case "png":
            mimetype = 'image/png';
            break;
          case "gif":
            mimetype = 'image/gif';
            break;
        }

        request.files.add(
          http.MultipartFile.fromBytes(
            'relationAttachment',
            await relationAttachment.readAsBytes(),
            filename: path.split("/").last,
            contentType: mimetype != null ? MediaType.parse(mimetype) : null,
          ),
        );
      }

      // Add Aadhaar front photo if provided
      if (aadhaarFront != null && aadhaarFront.path.isNotEmpty) {
        final path = aadhaarFront.path;
        final ext = path.split('.').last.toLowerCase();

        String? mimetype;
        switch (ext) {
          case "pdf":
            mimetype = 'application/pdf';
            break;
          case "jpeg":
          case "jpg":
            mimetype = 'image/jpeg';
            break;
          case "png":
            mimetype = 'image/png';
            break;
          case "gif":
            mimetype = 'image/gif';
            break;
        }

        request.files.add(
          http.MultipartFile.fromBytes(
            'aadhaarFront',
            await aadhaarFront.readAsBytes(),
            filename: path.split("/").last,
            contentType: mimetype != null ? MediaType.parse(mimetype) : null,
          ),
        );
      }

      // Add Aadhaar back photo if provided
      if (aadhaarBack != null && aadhaarBack.path.isNotEmpty) {
        final path = aadhaarBack.path;
        final ext = path.split('.').last.toLowerCase();

        String? mimetype;
        switch (ext) {
          case "pdf":
            mimetype = 'application/pdf';
            break;
          case "jpeg":
          case "jpg":
            mimetype = 'image/jpeg';
            break;
          case "png":
            mimetype = 'image/png';
            break;
          case "gif":
            mimetype = 'image/gif';
            break;
        }

        request.files.add(
          http.MultipartFile.fromBytes(
            'aadhaarBack',
            await aadhaarBack.readAsBytes(),
            filename: path.split("/").last,
            contentType: mimetype != null ? MediaType.parse(mimetype) : null,
          ),
        );
      }

      // Send request
      var response = await request.send();
      var responseString = await response.stream.bytesToString();
      ApiResponseHandler.handleStreamedResponse(response, url: url);
      if (response.statusCode == 200) {
        return fromJson(json.decode(responseString));
      } else if (response.statusCode == sessionTimeout) {
        return fromJson(timeoutResponse);
      } else {
        throw Exception(AppColors.baseError);
      }
    } on HandshakeException catch (_) {
      throw Exception(AppColors.connectError);
    } on SocketException catch (_) {
      throw Exception(AppColors.connectError);
    } on TimeoutException catch (_) {
      throw Exception(AppColors.connectError);
    } catch (_) {
      throw Exception(AppColors.baseError);
    }
  }

  Future<CustomerComplainModel> customerComplain(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders(includeApiKey: true))
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return CustomerComplainModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return CustomerComplainModel.fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  Future<CustomerMasterDropModel> customerDrop(String url) async {
    String? token = await getAuthToken();
    final response = await http
        .get(Uri.parse(url), headers: await getCommonHeaders(includeApiKey: true))
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return CustomerMasterDropModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return CustomerMasterDropModel.fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  Future<GatePassCompanyModel> getCompanyList2(String url, String body) async {
    final response = await http
        .post(Uri.parse(url), body: body, headers: await getCommonHeaders(includeApiKey: true))
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      // debug// debugPrint("Company List Get successfully : ${response.body}");
      return GatePassCompanyModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return GatePassCompanyModel.fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  Future<ComplainTypeModel> complainTypeDrop(String url) async {
    String? token = await getAuthToken();
    final response = await http
        .get(Uri.parse(url), headers: await getCommonHeaders(includeApiKey: true))
        .timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return ComplainTypeModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return ComplainTypeModel.fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  Future<MachineDropDownModel> machineDropDown(String url) async {
    String? token = await getAuthToken();
    final response =
        await Network._get(Uri.parse(url), headers: await getCommonHeaders()).timeout(const Duration(seconds: 90));
    ApiResponseHandler.handleResponse(response, url: url);
    if (response.statusCode == 200) {
      return MachineDropDownModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == sessionTimeout) {
      return MachineDropDownModel.fromJson(timeoutResponse);
    } else {
      throw Exception(AppColors.baseError);
    }
  }

  Future<BaseModel> createServiceReport({
    required String url,
    required String complainManagmentId,
    required String complainInwardId,
    required String remark,
    required File customerSignature,
    required File engineerSignature,
  }) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse(url),
    );

    request.fields['complainManagmentId'] = complainManagmentId;
    request.fields['complainInwardId'] = complainInwardId;
    request.fields['remark'] = remark;

    request.files.add(
      await http.MultipartFile.fromPath(
        'customerSignature', // MUST MATCH BACKEND
        customerSignature.path,
        contentType: MediaType('image', 'png'), // or jpeg
      ),
    );

    request.files.add(
      await http.MultipartFile.fromPath(
        'engineerSignature', // MUST MATCH BACKEND
        engineerSignature.path,
        contentType: MediaType('image', 'png'),
      ),
    );

    await applyCommonHeaders(request);
    request.headers['x-api-key'] = getXApiKey();

    var response = await request.send();
    var responseString = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(json.decode(responseString));
    } else {
      throw Exception(responseString);
    }
  }

  Future<BaseModel> verifyCloseOtpMultipart({
    required String url,
    required int complainManagementId,
    required int complainInwardId,
    required String otp,
    required String remark,
    required int engineerId,
    required bool billingRequired,
    required String solutionGivenBy,
    File? attachment,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));

    request.fields.addAll({
      'complainManagementId': complainManagementId.toString(),
      'complainInwardId': complainInwardId.toString(),
      'otp': otp,
      'remark': remark,
      'engineerId': engineerId.toString(),
      'billingRequired': billingRequired ? 'true' : 'false',
      'solutionGivenBy': solutionGivenBy,
    });

    if (attachment != null) {
      String mimeType = getMimeType(attachment.path);
      request.files.add(
        await http.MultipartFile.fromPath(
          'file', // MUST MATCH BACKEND
          attachment.path,
          contentType: MediaType.parse(mimeType),
        ),
      );
    }

    await applyCommonHeaders(request, includeApiKey: true);

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    ApiResponseHandler.handleStreamedResponse(response, url: url);
    if (response.statusCode == 200) {
      return BaseModel.fromJson(jsonDecode(responseBody));
    } else {
      throw Exception(responseBody);
    }
  }

  Future<void> downloadAndViewPDF(String url) async {
    try {
      final directory = await getTemporaryDirectory();
      final filePath = "${directory.path}/${url.split('/').last}";
      final response = await Network._get(Uri.parse(url), headers: await getCommonHeaders());
      if (response.statusCode == 200) {
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);
        await OpenFile.open(filePath);
      } else {
        debugPrint("Failed to download the PDF. Status code: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error downloading or opening PDF: $e");
    }
  }
}
