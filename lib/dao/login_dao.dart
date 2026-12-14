import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../components/config.dart';
import 'package:http_parser/http_parser.dart';
import '../global_helper/helper_function.dart';
import '../helper/custom_log.dart';

class LoginDao {
  Future login(
      {required String countryCode, required String phoneNumber}) async {
    var url = '${Config.url}/user/auth/send-otp';

    Map<String, dynamic> body = {
      "country_code": countryCode,
      "mobile": phoneNumber
    };

    final response = await http.post(Uri.parse(url),
        headers: Config.headers(), body: jsonEncode(body)).timeout(const Duration(seconds: 20));
    customLog("Response Status Code : ${response.statusCode} ${response.body}");

    return response;
  }

  Future verifyOtp({required String otp, required String otpToken,required String fcmToken}) async {
    var url = '${Config.url}/user/auth/verify-otp';
    Map<String, dynamic> body = {"otp_token": otpToken, "otp": otp,"fcm_token":fcmToken};

    final response = await http.post(
      Uri.parse(url),
      headers: Config.headers(),
      body: jsonEncode(body),
    ).timeout(const Duration(seconds: 20));

    customLog("Response Status Code : ${response.statusCode}");

    return response;
  }

  Future resendOtp({required String otpToken}) async {
    var url = '${Config.url}/user/auth/resend-otp';

    Map<String, dynamic> body = {"otp_token": otpToken};

    final response = await http.post(
      Uri.parse(url),
      headers: Config.headers(),
      body: jsonEncode(body),
    );

    customLog("Response Status Code : ${response.statusCode}");

    return response;
  }

  // Future uploadProfilePic({required File imagePath}) async {
  //   var url = '${Config.url}/user/profile/upload-image';
  //
  //   try {
  //     var request = http.MultipartRequest("POST", Uri.parse(url));
  //     request.headers.addAll({
  //       HttpHeaders.contentTypeHeader: "multipart/form-data",
  //       HttpHeaders.authorizationHeader: "Bearer ${Config.accessToken}",
  //     });
  //
  //     request.files.add(
  //       http.MultipartFile.fromBytes(
  //         'file',
  //         await File.fromUri(Uri.parse(imagePath.path)).readAsBytes(),
  //         filename: 'image.jpg',
  //         contentType: MediaType('image', 'jpg'),
  //       ),
  //     );
  //
  //     var streamedResponse = await request.send();
  //     final response = await http.Response.fromStream(streamedResponse);
  //
  //     customLog('Response status:${response.statusCode}');
  //     customLog('Response body of upload:${response.body.toString()}');
  //
  //     return response;
  //   } catch (error) {
  //     customLog("The error of Upload Mci : $error");
  //   }
  // }

  Future uploadProfilePic({required File imagePath}) async {
    var url = '${Config.url}/user/profile/upload-image';

    try {
      File? compressedImage = await compressImage(imagePath);
      if (compressedImage == null) {
        customLog("Image compression failed");
        return;
      }

      var request = http.MultipartRequest("POST", Uri.parse(url));
      request.headers.addAll({
        HttpHeaders.contentTypeHeader: "multipart/form-data",
        HttpHeaders.authorizationHeader: "Bearer ${Config.accessToken}",
      });

      request.files.add(
        http.MultipartFile.fromBytes(
          'file',
          await compressedImage.readAsBytes(),
          filename: 'image.jpg',
          contentType: MediaType('image', 'jpg'),
        ),
      );

      var streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      customLog('Response status:${response.statusCode}');
      customLog('Response body of upload:${response.body.toString()}');

      return response;
    } catch (error) {
      customLog("The error of Upload Mci : $error");
    }
  }

  Future registerAccount(
      {required String name,
      required dynamic age,
      required String profile_pic,
      required String user_type,
      required String email,
      required dynamic profession_type,
      required String pincode,
      required String city,
      required dynamic knownLanguages,
      required List<String> workImages,
      required dynamic gender,
      required dynamic bio,
      required dynamic experienced_years,
      required dynamic charges,
      required dynamic charge_type,
      required String userLatitude,
      required String userLongitude,
      required String cityId,
        required dynamic chargeTypeId,
        required dynamic profCategoryId,
        required dynamic localityId,
        bool negotiable = false,
        String? qualification,
      }) async {
    var url = '${Config.url}/user/profile/register';

    Map<String, dynamic> body = {
      "name": name,
      "age": age,
      "profile_pic": profile_pic,
      "email": email,
      "user_type": user_type,
      "profession_type": profession_type,
      "pincode": pincode,
      "city": city,
      "gender": gender,
      "known_languages": knownLanguages,
      "work_images": workImages,
      "bio": bio,
      "experienced_years": experienced_years,
      "charges": charges,
      "charge_type": charge_type,
      "userLatitude": userLatitude,
      "userLongitude": userLongitude,
      "city_id":cityId,
      "prof_category_id":profCategoryId,
      "charge_type_id":chargeTypeId,
      "negotiable": negotiable,
      "qualification": qualification,
      // "locality_id":localityId
    };
    final response = await http.post(
      Uri.parse(url),
      headers: Config.authHeaders(),
      body: jsonEncode(body),
    );

    customLog("Response Status Code : ${response.statusCode}");
    customLog('Response body:${response.body.toString()}');

    return response;
  }

  Future fetchCityLanguage() async {
    var url = '${Config.url}/common/cities?search&state=';
    final response = await http.get(
      Uri.parse(url),
    );
    return response;
  }

  Future fetchFessCharges() async {
    var url = '${Config.url}/common/fees-types';
    final response = await http.get(
      Uri.parse(url),
    );
    customLog('response');
    customLog(response);
    return response;
  }

  Future fetchAppVersions() async {
    var url = '${Config.url}/common/app-versions';
    final response = await http.get(
      Uri.parse(url),
    );
    customLog('response');
    customLog(response);
    return response;
  }


}
