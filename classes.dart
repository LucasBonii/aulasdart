void main(){


    Carro mercedes = Carro('Mercedes'); //Criação de um objeto
    print(mercedes.segredo);
    mercedes.segredo = "Muito dinheiro e velocidade"; //Editando o valor através do setter, utilizando set segredo. Utilizamos =
    print(mercedes.segredo);

    mercedes.setPreco(50.31); //Editando o valor através do setter, utilizando o void setPreco. Utilizamos ()
    print(mercedes.preco);

    //A classe Lucas herdou o método falar da classe Pai
    Lucas lucas = Lucas();
    lucas.falar();
}




class Carro{

    //final representa que essa variável é imutável, String? representa que pode ser nulo, var representa que o primeiro tipo a ser definido, será o tipo daquela variavel
    final String modelo;
    String _segredo = "Muito dinheiro";
    double _preco = 0;


    String get segredo => _segredo;
    set segredo(String valor) => _segredo = valor;

    double get preco => _preco;
    void setPreco(double novopreco){
        if (novopreco >= 1){
            _preco = novopreco;
        }
    }

    Carro(this.modelo); //Construtor
}


//Classe abstrata serve como "contrato"
abstract class Pessoa{
    String comunicar();
}

class PessoaET implements Pessoa{
    String comunicar(){
        return "Olá mundo";
    }
}

class PessoaHumana implements Pessoa{
    String comunicar(){
        return "Bom dia";
    }
}


//Herança
class Pai{
    void falar(){
        print("Olá! Tudo bem?");
    }
}

class Lucas extends Pai{
    
}