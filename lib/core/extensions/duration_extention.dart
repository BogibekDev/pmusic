String formatSecondsToMinutesSeconds(int totalSeconds) {
  final int minutes = totalSeconds ~/ 60; // Integer division to get minutes
  final int remainingSeconds = totalSeconds % 60; // Modulo to get remaining seconds

  // Pad with a leading zero if the number is less than 10
  final String minutesString = minutes.toString().padLeft(2, '0');
  final String secondsString = remainingSeconds.toString().padLeft(2, '0');

  return '$minutesString:$secondsString';
}

extension DurationExtention on Duration {
  String get mmSs => formatSecondsToMinutesSeconds(inSeconds);
}
