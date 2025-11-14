enum PlayerStatus {
  pure,
  loading,
  playing,
  pause;

  const PlayerStatus();

  bool get isPure => this == pure;

  bool get isLoading => this == loading;

  bool get isPlaying => this == playing;

  bool get isPaused => this == pause;
}
