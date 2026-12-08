import 'dart:math';

class GetandcheckModel {
  static const int min = 1;
  static const int max = 100;
  static const int totalRounds = 10;

  final Random _random = Random();

  int firstNumber = 0;
  int secondNumber = 0;

  int correct = 0;
  int incorrect = 0;
  int round = 0;

  GetandcheckModel() {
    newNumbers();
  }

  bool get isGameOver => round >= totalRounds;

  
  bool get isWin => correct >= 6;

  void reset() {
    correct = 0;
    incorrect = 0;
    round = 0;
    newNumbers();
  }

  int getRandomNumber([int? firstNum]) {
    if (firstNum == null ) {
      return min + _random.nextInt(max-min+1);
      
    }

    final int number = min + _random.nextInt(max-min);
    return number >= firstNum ? number+1 : number;
  }
  
  void newNumbers() {
    firstNumber = getRandomNumber();
    secondNumber = getRandomNumber(firstNumber);
  }

  
  void checkAnswer(int selected) {
    final int greater =
        firstNumber > secondNumber ? firstNumber : secondNumber;

    if (selected == greater) {
      correct++;
    } else {
      incorrect++;
    }
    round++;
  }
}
