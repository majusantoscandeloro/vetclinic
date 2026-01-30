import 'dart:convert';
import 'package:http/http.dart' as http;

class Address {
  final String zipCode;
  final String street;
  final String neighborhood;
  final String city;
  final String state;

  Address({
    required this.zipCode,
    required this.street,
    required this.neighborhood,
    required this.city,
    required this.state,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      zipCode: json['cep'] ?? '',
      street: json['logradouro'] ?? '',
      neighborhood: json['bairro'] ?? '',
      city: json['localidade'] ?? '',
      state: json['uf'] ?? '',
    );
  }
}

class ViaCepService {
  static const String _baseUrl = 'https://viacep.com.br/ws';

  static Future<Address?> fetchAddress(String zipCode) async {
    try {
      // Remove caracteres não numéricos
      final cleanZipCode = zipCode.replaceAll(RegExp(r'[^0-9]'), '');
      
      if (cleanZipCode.length != 8) {
        throw Exception('CEP inválido');
      }

      final response = await http.get(
        Uri.parse('$_baseUrl/$cleanZipCode/json/'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data['erro'] == true) {
          throw Exception('CEP não encontrado');
        }
        
        return Address.fromJson(data);
      } else {
        throw Exception('Erro ao buscar CEP');
      }
    } catch (e) {
      rethrow;
    }
  }
}
