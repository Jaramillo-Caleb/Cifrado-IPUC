enum TipoLinea {
  texto('TEXTO'),
  instrumental('INSTRUMENTAL');

  const TipoLinea(this.dbValue);
  final String dbValue;

  static TipoLinea fromDb(String value) => TipoLinea.values.firstWhere(
    (e) => e.dbValue == value,
    orElse: () => throw ArgumentError('TipoLinea inválido: $value'),
  );
}

enum ModoVista {
  letraAcordes('Letra + acordes'),
  soloLetra('Solo letra'),
  soloAcordes('Solo acordes'),
  soloTitulos('Solo títulos');

  const ModoVista(this.label);
  final String label;
}

enum EscalaPreferida {
  auto('AUTO'),
  sharp('SHARP'),
  flat('FLAT');

  const EscalaPreferida(this.dbValue);
  final String dbValue;

  static EscalaPreferida fromDb(String value) =>
      EscalaPreferida.values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => throw ArgumentError('EscalaPreferida inválida: $value'),
      );
}
