class UserState {}

final class UserInitial extends UserState {}

// final class storImage extends UserState {}

final class signInSuccess extends UserState {}

final class signInLoading extends UserState {}

final class signInFaliur extends UserState {
  final String message;

  signInFaliur({required this.message});
}

final class getUserSuccess extends UserState {}

final class getUserLoading extends UserState {}

final class getUserFaliur extends UserState {
  final String message;

  getUserFaliur({required this.message});
}
