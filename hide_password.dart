class HidePassword {
  bool _hidden = false;

  bool get hidden => _hidden;

  void togglePassword() {
    _hidden = !_hidden;
  }
}
