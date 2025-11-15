enum MainButtonState {
  primary,
  secondary,
  danger,
  linear,
  custom;

  const MainButtonState();

  bool get isPrimary => this == primary;

  bool get isSecondary => this == secondary;

  bool get isDanger => this == danger;

  bool get isLinear => this == linear;

  bool get isCustom => this == custom;
}
