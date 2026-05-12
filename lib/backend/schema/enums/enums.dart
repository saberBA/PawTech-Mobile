import 'package:collection/collection.dart';

enum Status {
  open,
  inProgress,
  resolved,
  closed,
}

// Nour's Health Consultation Types
enum ConsultationType {
  Visitederoutine,
  Vaccination,
  Urgence,
  Chirurgie,
  Control,
  Bilandesant,
}

// Nour's Suivi Types
enum SuiviType {
  Control,
  urgence,
  Routine,
}

// General Type enum (existing)
enum RecordType {
  health,
  nutrition,
  behavior,
  other,
}

enum Priority {
  low,
  medium,
  high,
  critical,
}

enum Role {
  Admin,
  Client,
  Veterinaire,
  AgentMunicipale,
}

enum TypeAlert {
  health,
  behavior,
  nutrition,
  safety,
  other,
}

enum ReclamationType {
  Chien,
  Eshop,
  Event,
  Health,
}

enum ReclamationPriority {
  Low,
  Medium,
  High,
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
    case (ConsultationType):
      return ConsultationType.values.deserialize(value) as T?;
    case (SuiviType):
      return SuiviType.values.deserialize(value) as T?;
    case (RecordType):
      return RecordType.values.deserialize(value) as T?;
    case (Priority):
      return Priority.values.deserialize(value) as T?;
    case (Role):
      return Role.values.deserialize(value) as T?;
    case (TypeAlert):
      return TypeAlert.values.deserialize(value) as T?;
    case (ReclamationType):
      return ReclamationType.values.deserialize(value) as T?;
    case (ReclamationPriority):
      return ReclamationPriority.values.deserialize(value) as T?;
    default:
      return null;
  }
}
