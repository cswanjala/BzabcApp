import 'dart:core';
import 'dart:math';


class Division {
  String quotient = '';
  String reminder = '';

  List<int> longDivision(int dividend, int divisor) {
    //
    quotient = '';

    reminder = '';

    List<int> longDivision = [];

    dividend = dividend.abs();

    divisor = divisor.abs();

    longDivision.add(dividend);

    longDivision.add(divisor);

    if (divisor == 0) {
      // The last entry is the answer.
      // Can't divide by zero and so invalid result
      longDivision.add(-1);
      return longDivision;
    }

    if (dividend < divisor) {
//      // The last entry is the answer.
//      // Can't divide into a smaller number and so zero.
//      longDivision[2] = 0;
//      return longDivision;
      longDivision.add(0);
      longDivision.add(dividend);
      longDivision.add(0);
      return longDivision;
    }

    List<String> digits = dividend.toString().split('');
    int reminderNumber;
    int answer;

    int divisorDigit = calculateDigit(divisor);

    for (int i = 0; i < digits.length; i++) {
      //
      reminder = '$reminder${digits[i]}';

      reminderNumber = int.tryParse(reminder) ?? 0;
// || reminder == "00" || reminder == "000"
      if (reminderNumber >= divisor || quotient != "") {
        answer = (reminderNumber / divisor).truncate();

        longDivision.add(answer * divisor);

        quotient = '$quotient$answer';

        reminder = (reminderNumber % divisor).toString();
      } else {
        if (i >= divisorDigit) {
          quotient = '${quotient}0';
        }
      }
    }

    longDivision.add(int.tryParse(reminder) ?? -1);

    longDivision.add(int.tryParse(quotient) ?? -1);

//    modifyResultToView(dividend, divisor);
    return longDivision;
  }

  String makeDivider(int reminderNumber, int tab) {
    return assemblyString(tab, ' ') +
        assemblyString(calculateDigit(reminderNumber), '-');
  }

  // void modifyResultToView(int dividend, int divisor) {
  //   List<int> index = []; //new int[3];
  //   for (int i = 0, j = 0; i < result.length; i++) {
  //     if (result[i] == '\n') {
  //       index[j] = i;
  //       j++;
  //     }
  //
  //     if (j == 3) {
  //       break;
  //     }
  //   }
  //
  //   int tab = calculateDigit(dividend) + 1 - index[0];
  //   result.insert(index[2], assemblyString(tab, ' ') +"│" + quotient.toString());
  //   result.insert(index[1], assemblyString(tab, ' ') +"│" + assemblyString(quotient.length(), '-'));
  //   result.insert(index[0], "│" + divisor);
  //   result.replace(1, index[0], dividend.toString());
  // }

  int calculateDigit(int i) => (log10(i) + 1).round();

  double log10(num x) => log(x) / ln10;

  String assemblyString(int numberOfSymbols, String symbol) {
    String string = '';
    for (int i = 0; i < numberOfSymbols; i++) {
      string = '$string $symbol';
    }
    return string;
  }
}
