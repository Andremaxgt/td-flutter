import 'package:boutique/data/product_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('fetchAll convertit le JSON', () async {
    final api = ProductApi(
        client: MockClient((_) async =>
            http.Response('[{"id":1,"title":"Sac","price":35}]', 200)));
    expect((await api.fetchAll()).single.price, 35.0);
  });

  test('erreur 500', () {
    final api = ProductApi(
        client: MockClient((_) async => http.Response('', 500)));
    expect(api.fetchAll(), throwsException);
  });
}
