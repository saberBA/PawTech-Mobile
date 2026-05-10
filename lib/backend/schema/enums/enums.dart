import 'package:collection/collection.dart';

enum Type {
  Visitederoutine,
  Vaccination,
  Urgence,
  Chirurgie,
  Control,
  Bilandesant,
}

enum TypeS {
  Control,
  urgence,
  Routine,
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
    case (Type):
      return Type.values.deserialize(value) as T?;
    case (TypeS):
      return TypeS.values.deserialize(value) as T?;
    default:
      return null;
  }
}
