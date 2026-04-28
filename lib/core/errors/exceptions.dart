abstract class Exceptions implements Exception {
  final String massage;
  const Exceptions(this.massage);
}

class RemoteException extends Exceptions {
  const RemoteException(super.massage);
}

class LocalException extends Exceptions {
  const LocalException(super.massage);
}
