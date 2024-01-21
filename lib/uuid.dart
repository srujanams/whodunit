import 'package:uuid/uuid.dart';

createUuid() {
  const uuid = Uuid();
  //Create UUID version-4
  return uuid.v4();
}

