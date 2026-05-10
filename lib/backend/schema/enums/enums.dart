import 'package:collection/collection.dart';

enum Status {
  Pending,
  InProgress,
  Resolved,
}

enum Type {
  Chien,
  Eshop,
  Event,
  Health,
}

enum Priority {
  Low,
  Meduim,
  High,
}

enum Role {
  Veterinaire,
  Client,
  Admin,
  Agent_municipale,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (Status):
      return Status.values.deserialize(value) as T?;
    case (Type):
      return Type.values.deserialize(value) as T?;
    case (Priority):
      return Priority.values.deserialize(value) as T?;
    case (Role):
      return Role.values.deserialize(value) as T?;
    default:
      return null;
  }
}
