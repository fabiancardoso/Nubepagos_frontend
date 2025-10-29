import "package:http/http.dart" as http;



class BaseUrl {
  String _wsBaseUrl = "ws://192.168.0.35:7000";
  String _baseUrl = "http://nubpay.local";
  Map<String, String> _headers = {
    'Content-Type': 'application/json; charset=UTF-8',
  };
  String get baseUrl => _baseUrl;
  String get wsBaseUrl => _wsBaseUrl;
  void addToHeader(String key, String value) {
    _headers[key] = value;
  }

  Future<http.Response> post(String endpoint, dynamic body) async {
    // if(kIsWeb){
    //   // final client = httpBrowser.BrowserClient();
    //   // return await client.post(Uri.parse("$_baseUrl$endpoint"),
    //   //  body: body, headers: _headers);
    // }
    return await http.post(Uri.parse("$_baseUrl$endpoint"),
        body: body, headers: _headers);
  }

  Future<http.Response> get(String endpoint) async {
 
    return await http.get(Uri.parse("$_baseUrl$endpoint"), headers: _headers);
  }

  Future<http.Response> delete(String endpoint, dynamic body) async {

    return await http.delete(Uri.parse("$_baseUrl$endpoint"),
        body: body, headers: _headers);
  }

  Future<http.Response> put(String endpoint, dynamic body) async {
 
    return await http.put(Uri.parse("$_baseUrl$endpoint"),
        body: body, headers: _headers);
  }
}
