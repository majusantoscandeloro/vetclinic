import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class Formatters {
  // Formatador de telefone (XX) XXXXX-XXXX
  static TextInputFormatter phoneFormatter() {
    return TextInputFormatter.withFunction((oldValue, newValue) {
      final text = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
      
      if (text.isEmpty) return newValue;
      
      final buffer = StringBuffer();
      
      if (text.length >= 1) {
        buffer.write('(${text.substring(0, text.length >= 2 ? 2 : text.length)}');
      }
      
      if (text.length >= 3) {
        buffer.write(') ${text.substring(2, text.length >= 7 ? 7 : text.length)}');
      }
      
      if (text.length >= 8) {
        buffer.write('-${text.substring(7, text.length >= 11 ? 11 : text.length)}');
      }
      
      return TextEditingValue(
        text: buffer.toString(),
        selection: TextSelection.collapsed(offset: buffer.length),
      );
    });
  }

  // Formatador de CEP XXXXX-XXX
  static TextInputFormatter zipCodeFormatter() {
    return TextInputFormatter.withFunction((oldValue, newValue) {
      final text = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
      
      if (text.isEmpty) return newValue;
      
      final buffer = StringBuffer();
      
      if (text.length >= 1) {
        buffer.write(text.substring(0, text.length >= 5 ? 5 : text.length));
      }
      
      if (text.length >= 6) {
        buffer.write('-${text.substring(5, text.length >= 8 ? 8 : text.length)}');
      }
      
      return TextEditingValue(
        text: buffer.toString(),
        selection: TextSelection.collapsed(offset: buffer.length),
      );
    });
  }

  // Formatador de peso (apenas números e ponto)
  static List<TextInputFormatter> weightFormatters() {
    return [
      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
    ];
  }

  // Formatar data para exibição
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  // Formatar data e hora para exibição
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
  }

  // Formatar hora para exibição
  static String formatTime(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  // Formatar telefone para exibição
  static String formatPhone(String phone) {
    final numbers = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (numbers.length == 11) {
      return '(${numbers.substring(0, 2)}) ${numbers.substring(2, 7)}-${numbers.substring(7)}';
    } else if (numbers.length == 10) {
      return '(${numbers.substring(0, 2)}) ${numbers.substring(2, 6)}-${numbers.substring(6)}';
    }
    return phone;
  }

  // Formatar CEP para exibição
  static String formatZipCode(String zipCode) {
    final numbers = zipCode.replaceAll(RegExp(r'[^0-9]'), '');
    if (numbers.length == 8) {
      return '${numbers.substring(0, 5)}-${numbers.substring(5)}';
    }
    return zipCode;
  }
}
