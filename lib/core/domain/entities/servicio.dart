import 'cancion.dart';
import 'servicio_item.dart';
import 'package:flutter/foundation.dart' show immutable;

@immutable
class Servicio {
  Servicio({
    required this.id,
    required this.nombre,
    List<ServicioItem> items = const [],
    required this.createdAt,
    required this.updatedAt,
  }) : items = List.unmodifiable(items) {
    if (nombre.trim().isEmpty) {
      throw ArgumentError('El nombre del servicio es obligatorio');
    }
    if (createdAt <= 0) throw ArgumentError('createdAt debe ser > 0');
    if (updatedAt < createdAt) {
      throw ArgumentError('updatedAt debe ser >= createdAt');
    }
  }

  final String id;
  final String nombre;
  final List<ServicioItem> items;
  final int createdAt;
  final int updatedAt;

  /// Agrega una referencia a [cancion] al final del servicio (permite repetir canción).
  Servicio agregarCancion({required String itemId, required Cancion cancion}) {
    final nuevoItem = ServicioItem(
      id: itemId,
      servicioId: id,
      cancionId: cancion.id,
      orden: items.length,
      cancion: cancion,
    );
    return copyWith(items: [...items, nuevoItem]);
  }

  /// Reordena un ítem desde [oldIdx] hasta [newIdx] (índices base 0 exactos)
  /// recalculando el campo `orden` secuencialmente.
  Servicio reordenar(int oldIdx, int newIdx) {
    if (oldIdx < 0 || oldIdx >= items.length) {
      throw RangeError.index(oldIdx, items, 'oldIdx');
    }
    if (newIdx < 0 || newIdx >= items.length) {
      throw RangeError.index(newIdx, items, 'newIdx');
    }
    if (oldIdx == newIdx) return this;

    final mutable = List<ServicioItem>.from(items);
    final moved = mutable.removeAt(oldIdx);
    mutable.insert(newIdx, moved);

    final reindexed = [
      for (var i = 0; i < mutable.length; i++) mutable[i].copyWith(orden: i),
    ];
    return copyWith(items: reindexed);
  }

  Servicio copyWith({
    String? id,
    String? nombre,
    List<ServicioItem>? items,
    int? createdAt,
    int? updatedAt,
  }) {
    return Servicio(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      items: items ?? this.items,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
