import 'package:firesoss/places_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('Overpass results use Thai names and sort by distance', () async {
    final stations = await http.runWithClient(
      () => fetchNearbyFireStations(0, 0),
      () => MockClient((request) async {
        return http.Response(
          '''
          {"elements":[
            {"type":"way","center":{"lat":0.02,"lon":0},
             "tags":{"name":"South","name:th":"สถานีทดสอบ","contact:phone":"000"}},
            {"type":"node","lat":0.01,"lon":0,"tags":{"name":"Near"}},
            {"type":"node","tags":{"name":"Missing coordinates"}}
          ]}
          ''',
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }),
    );

    expect(stations.map((s) => s.name), ['Near', 'สถานีทดสอบ']);
    expect(stations.first.distanceKm, closeTo(1.112, 0.01));
    expect(stations.first.phone, isEmpty);
    expect(stations.last.distanceKm, closeTo(2.224, 0.01));
    expect(stations.last.phone, '000');
  });

  for (final code in [200, 503]) {
    test(
      'No invented stations when Overpass returns $code without results',
      () async {
        var requested = false;
        final stations = await http.runWithClient(
          () => fetchNearbyFireStations(0, 0),
          () => MockClient((request) async {
            requested = request.url.host == 'overpass-api.de';
            return http.Response('{"elements":[]}', code);
          }),
        );
        expect(requested, isTrue);
        expect(stations, isEmpty);
      },
    );
  }
}
