abstract class AuthEvent {}

class CheckAuthEvent extends AuthEvent {}

class LoginSubmittedEvent extends AuthEvent {
  final String username;
  final String password;

  LoginSubmittedEvent({required this.username, required this.password});
}

class LogoutEvent extends AuthEvent {}
