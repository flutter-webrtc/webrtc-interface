import 'package:test/test.dart';
import 'package:webrtc_interface/webrtc_interface.dart';

void main() {
  test('serializes the stopped transceiver direction as stopped', () {
    expect(typeRtpTransceiverDirectionToString[TransceiverDirection.Stopped],
        'stopped');
  });

  test('all transceiver directions round-trip through their strings', () {
    for (final direction in TransceiverDirection.values) {
      final value = typeRtpTransceiverDirectionToString[direction];
      expect(typeStringToRtpTransceiverDirection[value], direction);
    }
  });
}
