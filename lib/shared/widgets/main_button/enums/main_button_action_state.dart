enum MainButtonActionState {
  pure,
  loading,
  disabled;

  const MainButtonActionState();

  bool get isPure => this == pure;

  bool get isLoading => this == loading;

  bool get isDisabled => this == disabled;
}
