class AuthEventSink {
  void Function()? _onSessionExpired;
  void Function()? _onAccessRemoved;

  void bind({
    required void Function() onSessionExpired,
    required void Function() onAccessRemoved,
  }) {
    _onSessionExpired = onSessionExpired;
    _onAccessRemoved = onAccessRemoved;
  }

  void unbind() {
    _onSessionExpired = null;
    _onAccessRemoved = null;
  }

  void notifySessionExpired() {
    _onSessionExpired?.call();
  }

  void notifyAccessRemoved() {
    _onAccessRemoved?.call();
  }
}
