import 'dart:math';
List gerarJogos(int intType, int generateType, List fixedNumbers){
    List lista = [];
    lista = lista + fixedNumbers;
    final secureRandom = Random.secure();
    while (lista.length < generateType) {
    int randomNumber = secureRandom.nextInt(intType) + 1;
    if (lista.contains(randomNumber)){

    } else {
        lista.add(randomNumber);
        lista.sort();
    }
    }
    return lista;
}