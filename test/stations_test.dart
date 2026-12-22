import 'package:firesoss/places_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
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
