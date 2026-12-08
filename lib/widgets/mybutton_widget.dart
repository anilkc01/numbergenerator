
import 'package:material_ui/material_ui.dart';

class MyButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
          elevation: 5,
          textStyle: TextStyle(fontSize: 20, fontWeight: .bold),
          shape: RoundedRectangleBorder(
            borderRadius: .circular(50),
          )
        ),
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}
