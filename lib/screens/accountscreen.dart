import 'dart:io';
import 'package:dart_assincronismo/models/account.dart';
import 'package:dart_assincronismo/services/accountservice.dart';

class Accountscreen {
  final Accountservice _accountService = Accountservice();

  void initializeStream(){
    _accountService.streamInfos.listen((event) => print(event),);
  }
  void runChatBot() async{
    print("Bom dia! Eu sou o Lewis, assistente do Banco d'Ouro!");
    print("que bom te ter aqui com a gente.");

    bool isRunning = true;
    while(isRunning){
      print("Como eu posso te ajudar? (digite o numero desejado)");
      print("1 - Ver todas suas contas.");
      print("2 - Adicionar nova conta");
      print("3 - sair.");
      String? input = stdin.readLineSync();
      if (input != null){
        switch(input){
          case "1":
          { 
            await _getAllAccounts();
            break;
          }
          case "2":
          { 
            await _addExampleAccount();
            break;
          }
          case "3":
          { 
            isRunning = false;
            print("Te vejo na proxima!");
            break;
          }
          default:
          {
              print("Não entendi.Tente novamente.");
          }
        }
      }
   }
 }  
    dynamic _getAllAccounts() async{
        List <Account> listAccounts = await _accountService.getAll();
        print(listAccounts);
  }
      _addExampleAccount() async{
    Account example = Account(
      id: "ID055",
      name: "Haley",
      lastName: "Chirívia",
      balance: 8002,
      ); 
    await _accountService.addAccount(example);
  }
}