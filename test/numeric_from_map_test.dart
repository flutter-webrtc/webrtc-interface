import 'package:test/test.dart';
import 'package:webrtc_interface/webrtc_interface.dart';

void main() {
  group('Numeric coercion in fromMap', () {
    test('RTCRtpEncoding.fromMap accepts int, double, and null scaleResolutionDownBy', () {
      final fromInt = RTCRtpEncoding.fromMap({
        'active': true,
        'scaleResolutionDownBy': 2,
      });
      expect(fromInt.scaleResolutionDownBy, 2.0);
      expect(fromInt.scaleResolutionDownBy, isA<double>());

      final fromDouble = RTCRtpEncoding.fromMap({
        'active': true,
        'scaleResolutionDownBy': 1.5,
      });
      expect(fromDouble.scaleResolutionDownBy, 1.5);

      final fromNull = RTCRtpEncoding.fromMap({
        'active': true,
      });
      expect(fromNull.scaleResolutionDownBy, isNull);
    });

    test('StatsReport.fromMap accepts int and double timestamp', () {
      final fromInt = StatsReport.fromMap({
        'id': 'stats-1',
        'type': 'inbound-rtp',
        'timestamp': 1700000000,
      });
      expect(fromInt.timestamp, 1700000000.0);
      expect(fromInt.timestamp, isA<double>());

      final fromDouble = StatsReport.fromMap({
        'id': 'stats-2',
        'type': 'outbound-rtp',
        'timestamp': 1700000000.5,
      });
      expect(fromDouble.timestamp, 1700000000.5);
    });
  });
}
