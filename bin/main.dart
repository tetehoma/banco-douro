import 'package:http/http.dart';

void main() {
  print("Olá mundo");
  requestData();
}

//assincronismo algo que vai demorar/ future
void requestData() {
  String url =
      "https://gist.githubusercontent.com/tetehoma/a76368d32f7028770d8efccaf4fe7e47/raw/ed037820984341324dbf8b93234b38ca9dad30c3/accounts.json";
  Future <Response> futureResponse = get(Uri.parse(url));
  print(futureResponse);
}

//o Uri passa o valor da url para um formato legivel