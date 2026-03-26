import 'dart:convert';

void main(){

    String json = '''
        {
            "usuario": "lucasbonii2005@gmail.com",
            "senha": "teste1234",
            "permissions": ["admin", "player"]
        }
    ''';
    //CONVERTE JSON PARA MAPA
    Map convertido_mapa = jsonDecode(json);
    print(convertido_mapa);
    print(convertido_mapa['permissions'][0]);

    //CONVERTE MAPA PARA JSON
    String json_final = jsonEncode(convertido_mapa);
    print(json_final);
}