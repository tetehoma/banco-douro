import 'dart:async';
import 'package:dart_assincronismo/api_key.dart';
import 'package:http/http.dart';
import 'dart:convert';

//criando uma stream
StreamController<String> streamController = StreamController<String>();

void main() {
StreamSubscription streamSubscription =
 streamController.stream.listen(
  (String info) {
  print(info);
},);
requestData();
requestDataAsync();
 sendDataAsync({
   "id": "NEW0001",
   "name": "Flutter",
    "lastName": "Dart",
  "balance": 5000,
  });
}

//assincronismo algo que vai demorar/ future
void requestData() {
  String url =
      "https://gist.githubusercontent.com/tetehoma/a76368d32f7028770d8efccaf4fe7e47/raw/ed037820984341324dbf8b93234b38ca9dad30c3/accounts.json";
  Future<Response> futureResponse = get(Uri.parse(url));
  //o objeto é do tipo Response, uma classe criada para organizar as informações.
  futureResponse.then((Response response) {
    streamController.add("${DateTime.now()}| Requisição de leitura (usando then).");
  });
}

//todo retorno de uma funcao assincrona é um future
Future<List<dynamic>> requestDataAsync() async {
  String url =
      "https://gist.githubusercontent.com/tetehoma/a76368d32f7028770d8efccaf4fe7e47/raw/ed037820984341324dbf8b93234b38ca9dad30c3/accounts.json";
  Response response = await get(Uri.parse(url));
      streamController.add("${DateTime.now()}| Requisição de leitura.");
  return json.decode(response.body);
}

//o Uri passa o valor da url para um formato legivel
void sendDataAsync(Map<String, dynamic> mapAccount) async {
  //cria uma lista que vai receber o retorno da funcao requestData, ou seja, a lista inicial
  List<dynamic> listAccounts = await requestDataAsync();
  //adiciona os valores da lista inicial a uma nova lista dinamica
  listAccounts.add(mapAccount);
  //adiciona o mapaccount(novo valor) a lista dinamica
  String content = json.encode(listAccounts);
  // pega o objeto e transforma em uma string json
  //pega o arquivo url e tenta enviar o conteudo novo no novo objeto Response.
  //alterando a url para usar a chve api - padrão de api
  String url = "https://api.github.com/gists/a76368d32f7028770d8efccaf4fe7e47";
  Response response = await post(
    Uri.parse(url),
    headers: {"Authorization": "Bearer $githubApiKey"},
    body: json.encode({
      "description": "account.json",
      "public": true,
      "files": {
        "accounts.json": {"content": content},
      },
    }),
  );
  if(response.statusCode.toString()[0] == "2"){
         streamController.add("${DateTime.now()}| Requisição de adição bem sucedida (${mapAccount["name"]})");
  } else{
         streamController.add("${DateTime.now()}| Requisição falhou(${mapAccount["name"]})");

  }
}
