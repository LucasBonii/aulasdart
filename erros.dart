// Try- Cath básico
void example1() {
  try {
    int _ = 10 ~/ 0;
  } catch (e) {
    print('Caiu no erro: $e');
  }
}


void example2() {
  try {
    // Lanço uma exceção personalizada 
    throw Exception('Algo deu errado');
  } catch (e) {
    print('Erro: $e');
  }
}

//Finally executa independente de erro
void example3(){
    try {
    print("Abrindo porta da garagem...");
    throw Exception();
  } catch (e) {
    print("Erro ao abrir!");
  } finally {
    print("Limpando as ferramentas."); // Roda sempre!
  }
}


// void example4(){

//     try {
//       int result = 10 ~/ 0;
//   } on IntegerDivisionByZeroException {
//     print("Você tentou dividir por zero!");
//   } catch (e) {
//     print("Aconteceu um erro que eu não esperava: $e");
//   }
// }



void funcaoC() {

  // O erro nasce aqui
  try {
      int _ = 10 ~/ 0;
    } catch (e) {
      throw Exception("Erro na C!");
}
}

void funcaoB() {
  funcaoC(); // B chama C, mas não tem 'try/catch'
}

void funcaoA() {
  try {
    funcaoB(); // A chama B
  } catch (e) {
    print("A função A capturou o erro que veio lá da C: $e");
  }
}







void main() {
  example1();
  print("____________________________________");
  example2();
  print("____________________________________");
  example3();
  print("____________________________________");
  //example4();
  //print("____________________________________");
  funcaoA();
}