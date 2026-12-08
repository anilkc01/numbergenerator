import 'package:material_ui/material_ui.dart';
import 'package:numbergenerator/models/getandcheck_model.dart';
import 'package:numbergenerator/widgets/mybutton_widget.dart';

class MainPage extends StatefulWidget {
  const new({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  bool showGame = true;
  final GetandcheckModel model = GetandcheckModel();


  void onNumberSelected(int selected) {
    setState(() {
      model.checkAnswer(selected);
      if (model.isGameOver) {
        showGame = false;
      } else {
        model.newNumbers();
      }
    });
  }

  void onReset() {
    setState(() {
      model.reset();
      showGame = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title:Text("Number Generator"),backgroundColor:Colors.white, centerTitle: true),
      body:  showGame
            ? Container(
                color: Colors.white,
                width: double.infinity,
                height: double.infinity,
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: .center,
                  children: [
                    Text("Tap the greater number", style: TextStyle(fontSize: 18, fontWeight: .bold),),
                    const SizedBox(height: 50),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyButtonWidget(
                            text: '${model.firstNumber}',
                            onPressed: () => onNumberSelected(model.firstNumber),
                          ),
                        
                         MyButtonWidget(
                            text: '${model.secondNumber}',
                            onPressed: () => onNumberSelected(model.secondNumber),
                          ),
                        
                      ],
                    ),
                  ],
                ),
              )
            : Container(
                color: model.isWin ? Colors.green : Colors.red,
                width: double.infinity,
                height: double.infinity,
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      model.isWin ? 'You Win!' : 'You Lose!',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Correct: ${model.correct}',
                      style: const TextStyle(fontSize: 20, color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Incorrect: ${model.incorrect}',
                      style: const TextStyle(fontSize: 20, color: Colors.white),
                    ),
                    const SizedBox(height: 30),
                    MyButtonWidget(
                      text: 'Reset',
                      onPressed: onReset,
                    ),
                  ],
                ),
              ),
      );
  }
}