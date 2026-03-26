void main (){

  //Mapas
  print('---------------MAPAS---------------');
  Map<String, int> mapa = {'chave': 1};
  mapa.putIfAbsent('Segundo', () => 2);
  print(mapa);
  mapa['Terceiro'] = 3;
  print(mapa);

  mapa.remove('Segundo');
  mapa.update('Terceiro', (value) => 33);

  print(mapa);

  mapa.forEach((chave,valor) => print('A chave é $chave, o valor eh $valor'));
  mapa.keys.forEach(print);
  print('------------------------------');
  mapa.values.forEach(print);


  print('---------------LISTAS---------------');
  listas();
}


void listas(){

  //Listas
  List<int> lista = [1,2,3];
  print(lista);
  lista.add(4);
  print(lista);
  lista.addAll([5,6,7]);
  print(lista);
}