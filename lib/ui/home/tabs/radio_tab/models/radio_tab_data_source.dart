import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:islami_c14/ui/home/tabs/radio_tab/models/radio_response_model/radio_response_model.dart';

import 'reciters_response_model.dart/reciters_response_model.dart';

class RadioTabDataSource {
  static const String baseUrl = 'mp3quran.net';

  static Future<List<Radios>?> getAvalibleRadios() async {
    Uri uri = Uri.https(baseUrl, '/api/v3/radios', {'language': 'eng'});

    http.Response response = await http.get(uri);
    var json = jsonDecode(response.body);
    RadioResponseModel responseModel = RadioResponseModel.fromJson(json);

    return responseModel.radios;
  }

  static Future<List<Reciters>?> getAvalibleRecites() async {
    Uri uri = Uri.https(baseUrl, '/api/v3/reciters', {'language': 'eng'});

    http.Response response = await http.get(uri);
    var json = jsonDecode(response.body);
    RecitersResponseModel responseModel = RecitersResponseModel.fromJson(json);

    return responseModel.reciters;
  }
}
