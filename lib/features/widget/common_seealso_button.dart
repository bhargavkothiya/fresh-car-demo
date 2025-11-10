import 'package:flutter/cupertino.dart';

class CommonSeeAlsoButton extends StatelessWidget {
  String? buttonText;

  CommonSeeAlsoButton({this.buttonText, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 8),
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: Color(0xffF0F9FF),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Color(0xffB9E6FE)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            buttonText ?? "Text",
            style: TextStyle(
              color: Color(0xff3478AA),
              fontSize: 16,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(width: 8),
          Image.asset("assets/images/exportIcon.png", height: 20, width: 20),
        ],
      ),
    );
  }
}
