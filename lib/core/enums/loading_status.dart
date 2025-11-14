enum LoadingStatus {
  pure,
  loading,
  loadSucceed,
  loadFailed;

  const LoadingStatus();

  bool get isPure => this == pure;

  bool get isLoading => this == loading;

  bool get isLoadSucceed => this == loadSucceed;

  bool get isLoadFailed => this == loadFailed;
}
