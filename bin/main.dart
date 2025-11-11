import 'package:http/http.dart';
import 'dart:convert';

void main() {
  print("Olá mundo");
 // requestData();
 requestDataAsync();
}

//assincronismo algo que vai demorar/ future
void requestData() {
  String url =
      "https://gist.githubusercontent.com/tetehoma/a76368d32f7028770d8efccaf4fe7e47/raw/ed037820984341324dbf8b93234b38ca9dad30c3/accounts.json";
  Future<Response> futureResponse = get(Uri.parse(url));
  print(futureResponse);
  //o objeto é do tipo Response, uma classe criada para organizar as informações.
  futureResponse.then((Response response) {
    print(response);
    print(response.body); 
    List<dynamic> listAcounts = json.decode(response.body);
    Map<String, dynamic> mapCarla = listAcounts.firstWhere((element) => element["name"] == "Carla");
   print(mapCarla["balance"]);
  });
  print("Ultima coisa a acontecer na funçao.");
}

void requestDataAsync() async{
    String url =
      "https://gist.githubusercontent.com/tetehoma/a76368d32f7028770d8efccaf4fe7e47/raw/ed037820984341324dbf8b93234b38ca9dad30c3/accounts.json";
  Response response = await get(Uri.parse(url));
  print(json.decode(response.body)[0]);
  print("De fato a ultima coisa a acontecer.");
}
//o Uri passa o valor da url para um formato legivel