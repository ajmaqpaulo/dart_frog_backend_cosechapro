enum ProducerStatus {
  activo,
  enDeuda,
  blacklisted,
  inactivo;

  String get label => switch (this) {
        ProducerStatus.activo => 'Activo',
        ProducerStatus.enDeuda => 'En deuda',
        ProducerStatus.blacklisted => 'Bloqueado',
        ProducerStatus.inactivo => 'Inactivo',
      };
}

enum CoffeeQuality {
  shb,
  hb,
  sh,
  epw,
  pw,
  standard;

  String get label => switch (this) {
        CoffeeQuality.shb => 'SHB — Strictly Hard Bean',
        CoffeeQuality.hb => 'HB — Hard Bean',
        CoffeeQuality.sh => 'SH — Semi-Hard',
        CoffeeQuality.epw => 'EPW — Extra Prime Washed',
        CoffeeQuality.pw => 'PW — Prime Washed',
        CoffeeQuality.standard => 'Estándar',
      };
}

enum CoffeeVariety {
  bourbon,
  caturra,
  catuai,
  typica,
  pache,
  catimor,
  marsellesa,
  other;
}

enum Region {
  huehuetenango,
  antigua,
  atitlan,
  coban,
  sanMarcos,
  fraijanes,
  nuevoOriente,
  acatenango;

  String get label => switch (this) {
        Region.huehuetenango => 'Huehuetenango',
        Region.antigua => 'Antigua',
        Region.atitlan => 'Atitlán',
        Region.coban => 'Cobán',
        Region.sanMarcos => 'San Marcos',
        Region.fraijanes => 'Fraijanes',
        Region.nuevoOriente => 'Nuevo Oriente',
        Region.acatenango => 'Acatenango',
      };
}

// Solo en cliente (Drift). No viaja al servidor.
enum SyncStatus { pending, syncing, synced, failed }

enum LiquidationStatus { draft, issued, paid, voided }

enum AdvanceStatus { pending, deducted, forgiven }

enum UserRole { gerente, basculista, productor, admin }

enum HarvestPhase {
  preCosecha,
  cosechaPico,
  postCosecha;
}
