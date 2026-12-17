// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ProfilsTable extends Profils with TableInfo<$ProfilsTable, Profil> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _jabatanMeta = const VerificationMeta(
    'jabatan',
  );
  @override
  late final GeneratedColumn<String> jabatan = GeneratedColumn<String>(
    'jabatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _namaProgramMeta = const VerificationMeta(
    'namaProgram',
  );
  @override
  late final GeneratedColumn<String> namaProgram = GeneratedColumn<String>(
    'nama_program',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _lokasiKerjaMeta = const VerificationMeta(
    'lokasiKerja',
  );
  @override
  late final GeneratedColumn<String> lokasiKerja = GeneratedColumn<String>(
    'lokasi_kerja',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _namaPimpinanMeta = const VerificationMeta(
    'namaPimpinan',
  );
  @override
  late final GeneratedColumn<String> namaPimpinan = GeneratedColumn<String>(
    'nama_pimpinan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Junaedi Hambali'),
  );
  static const VerificationMeta _fotoPathMeta = const VerificationMeta(
    'fotoPath',
  );
  @override
  late final GeneratedColumn<String> fotoPath = GeneratedColumn<String>(
    'foto_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nama,
    jabatan,
    namaProgram,
    lokasiKerja,
    namaPimpinan,
    fotoPath,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profils';
  @override
  VerificationContext validateIntegrity(
    Insertable<Profil> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    }
    if (data.containsKey('jabatan')) {
      context.handle(
        _jabatanMeta,
        jabatan.isAcceptableOrUnknown(data['jabatan']!, _jabatanMeta),
      );
    }
    if (data.containsKey('nama_program')) {
      context.handle(
        _namaProgramMeta,
        namaProgram.isAcceptableOrUnknown(
          data['nama_program']!,
          _namaProgramMeta,
        ),
      );
    }
    if (data.containsKey('lokasi_kerja')) {
      context.handle(
        _lokasiKerjaMeta,
        lokasiKerja.isAcceptableOrUnknown(
          data['lokasi_kerja']!,
          _lokasiKerjaMeta,
        ),
      );
    }
    if (data.containsKey('nama_pimpinan')) {
      context.handle(
        _namaPimpinanMeta,
        namaPimpinan.isAcceptableOrUnknown(
          data['nama_pimpinan']!,
          _namaPimpinanMeta,
        ),
      );
    }
    if (data.containsKey('foto_path')) {
      context.handle(
        _fotoPathMeta,
        fotoPath.isAcceptableOrUnknown(data['foto_path']!, _fotoPathMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profil map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profil(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      jabatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jabatan'],
      )!,
      namaProgram: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_program'],
      )!,
      lokasiKerja: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lokasi_kerja'],
      )!,
      namaPimpinan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_pimpinan'],
      )!,
      fotoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProfilsTable createAlias(String alias) {
    return $ProfilsTable(attachedDatabase, alias);
  }
}

class Profil extends DataClass implements Insertable<Profil> {
  final String id;
  final String nama;
  final String jabatan;
  final String namaProgram;
  final String lokasiKerja;
  final String namaPimpinan;
  final String? fotoPath;
  final int createdAt;
  final int updatedAt;
  const Profil({
    required this.id,
    required this.nama,
    required this.jabatan,
    required this.namaProgram,
    required this.lokasiKerja,
    required this.namaPimpinan,
    this.fotoPath,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nama'] = Variable<String>(nama);
    map['jabatan'] = Variable<String>(jabatan);
    map['nama_program'] = Variable<String>(namaProgram);
    map['lokasi_kerja'] = Variable<String>(lokasiKerja);
    map['nama_pimpinan'] = Variable<String>(namaPimpinan);
    if (!nullToAbsent || fotoPath != null) {
      map['foto_path'] = Variable<String>(fotoPath);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ProfilsCompanion toCompanion(bool nullToAbsent) {
    return ProfilsCompanion(
      id: Value(id),
      nama: Value(nama),
      jabatan: Value(jabatan),
      namaProgram: Value(namaProgram),
      lokasiKerja: Value(lokasiKerja),
      namaPimpinan: Value(namaPimpinan),
      fotoPath: fotoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoPath),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Profil.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profil(
      id: serializer.fromJson<String>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      jabatan: serializer.fromJson<String>(json['jabatan']),
      namaProgram: serializer.fromJson<String>(json['namaProgram']),
      lokasiKerja: serializer.fromJson<String>(json['lokasiKerja']),
      namaPimpinan: serializer.fromJson<String>(json['namaPimpinan']),
      fotoPath: serializer.fromJson<String?>(json['fotoPath']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nama': serializer.toJson<String>(nama),
      'jabatan': serializer.toJson<String>(jabatan),
      'namaProgram': serializer.toJson<String>(namaProgram),
      'lokasiKerja': serializer.toJson<String>(lokasiKerja),
      'namaPimpinan': serializer.toJson<String>(namaPimpinan),
      'fotoPath': serializer.toJson<String?>(fotoPath),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Profil copyWith({
    String? id,
    String? nama,
    String? jabatan,
    String? namaProgram,
    String? lokasiKerja,
    String? namaPimpinan,
    Value<String?> fotoPath = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => Profil(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    jabatan: jabatan ?? this.jabatan,
    namaProgram: namaProgram ?? this.namaProgram,
    lokasiKerja: lokasiKerja ?? this.lokasiKerja,
    namaPimpinan: namaPimpinan ?? this.namaPimpinan,
    fotoPath: fotoPath.present ? fotoPath.value : this.fotoPath,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Profil copyWithCompanion(ProfilsCompanion data) {
    return Profil(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      jabatan: data.jabatan.present ? data.jabatan.value : this.jabatan,
      namaProgram: data.namaProgram.present
          ? data.namaProgram.value
          : this.namaProgram,
      lokasiKerja: data.lokasiKerja.present
          ? data.lokasiKerja.value
          : this.lokasiKerja,
      namaPimpinan: data.namaPimpinan.present
          ? data.namaPimpinan.value
          : this.namaPimpinan,
      fotoPath: data.fotoPath.present ? data.fotoPath.value : this.fotoPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profil(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('jabatan: $jabatan, ')
          ..write('namaProgram: $namaProgram, ')
          ..write('lokasiKerja: $lokasiKerja, ')
          ..write('namaPimpinan: $namaPimpinan, ')
          ..write('fotoPath: $fotoPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nama,
    jabatan,
    namaProgram,
    lokasiKerja,
    namaPimpinan,
    fotoPath,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profil &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.jabatan == this.jabatan &&
          other.namaProgram == this.namaProgram &&
          other.lokasiKerja == this.lokasiKerja &&
          other.namaPimpinan == this.namaPimpinan &&
          other.fotoPath == this.fotoPath &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProfilsCompanion extends UpdateCompanion<Profil> {
  final Value<String> id;
  final Value<String> nama;
  final Value<String> jabatan;
  final Value<String> namaProgram;
  final Value<String> lokasiKerja;
  final Value<String> namaPimpinan;
  final Value<String?> fotoPath;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ProfilsCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.jabatan = const Value.absent(),
    this.namaProgram = const Value.absent(),
    this.lokasiKerja = const Value.absent(),
    this.namaPimpinan = const Value.absent(),
    this.fotoPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilsCompanion.insert({
    required String id,
    this.nama = const Value.absent(),
    this.jabatan = const Value.absent(),
    this.namaProgram = const Value.absent(),
    this.lokasiKerja = const Value.absent(),
    this.namaPimpinan = const Value.absent(),
    this.fotoPath = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Profil> custom({
    Expression<String>? id,
    Expression<String>? nama,
    Expression<String>? jabatan,
    Expression<String>? namaProgram,
    Expression<String>? lokasiKerja,
    Expression<String>? namaPimpinan,
    Expression<String>? fotoPath,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (jabatan != null) 'jabatan': jabatan,
      if (namaProgram != null) 'nama_program': namaProgram,
      if (lokasiKerja != null) 'lokasi_kerja': lokasiKerja,
      if (namaPimpinan != null) 'nama_pimpinan': namaPimpinan,
      if (fotoPath != null) 'foto_path': fotoPath,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilsCompanion copyWith({
    Value<String>? id,
    Value<String>? nama,
    Value<String>? jabatan,
    Value<String>? namaProgram,
    Value<String>? lokasiKerja,
    Value<String>? namaPimpinan,
    Value<String?>? fotoPath,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProfilsCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      jabatan: jabatan ?? this.jabatan,
      namaProgram: namaProgram ?? this.namaProgram,
      lokasiKerja: lokasiKerja ?? this.lokasiKerja,
      namaPimpinan: namaPimpinan ?? this.namaPimpinan,
      fotoPath: fotoPath ?? this.fotoPath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (jabatan.present) {
      map['jabatan'] = Variable<String>(jabatan.value);
    }
    if (namaProgram.present) {
      map['nama_program'] = Variable<String>(namaProgram.value);
    }
    if (lokasiKerja.present) {
      map['lokasi_kerja'] = Variable<String>(lokasiKerja.value);
    }
    if (namaPimpinan.present) {
      map['nama_pimpinan'] = Variable<String>(namaPimpinan.value);
    }
    if (fotoPath.present) {
      map['foto_path'] = Variable<String>(fotoPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilsCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('jabatan: $jabatan, ')
          ..write('namaProgram: $namaProgram, ')
          ..write('lokasiKerja: $lokasiKerja, ')
          ..write('namaPimpinan: $namaPimpinan, ')
          ..write('fotoPath: $fotoPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BulansTable extends Bulans with TableInfo<$BulansTable, Bulan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BulansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stafIdMeta = const VerificationMeta('stafId');
  @override
  late final GeneratedColumn<String> stafId = GeneratedColumn<String>(
    'staf_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tahunMeta = const VerificationMeta('tahun');
  @override
  late final GeneratedColumn<int> tahun = GeneratedColumn<int>(
    'tahun',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bulanMeta = const VerificationMeta('bulan');
  @override
  late final GeneratedColumn<int> bulan = GeneratedColumn<int>(
    'bulan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('draf'),
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _revisiMeta = const VerificationMeta('revisi');
  @override
  late final GeneratedColumn<int> revisi = GeneratedColumn<int>(
    'revisi',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _snapshotNamaMeta = const VerificationMeta(
    'snapshotNama',
  );
  @override
  late final GeneratedColumn<String> snapshotNama = GeneratedColumn<String>(
    'snapshot_nama',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _snapshotJabatanMeta = const VerificationMeta(
    'snapshotJabatan',
  );
  @override
  late final GeneratedColumn<String> snapshotJabatan = GeneratedColumn<String>(
    'snapshot_jabatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _snapshotNamaProgramMeta =
      const VerificationMeta('snapshotNamaProgram');
  @override
  late final GeneratedColumn<String> snapshotNamaProgram =
      GeneratedColumn<String>(
        'snapshot_nama_program',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _snapshotLokasiKerjaMeta =
      const VerificationMeta('snapshotLokasiKerja');
  @override
  late final GeneratedColumn<String> snapshotLokasiKerja =
      GeneratedColumn<String>(
        'snapshot_lokasi_kerja',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _snapshotNamaPimpinanMeta =
      const VerificationMeta('snapshotNamaPimpinan');
  @override
  late final GeneratedColumn<String> snapshotNamaPimpinan =
      GeneratedColumn<String>(
        'snapshot_nama_pimpinan',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _snapshotCatatanMeta = const VerificationMeta(
    'snapshotCatatan',
  );
  @override
  late final GeneratedColumn<String> snapshotCatatan = GeneratedColumn<String>(
    'snapshot_catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lockedAtMeta = const VerificationMeta(
    'lockedAt',
  );
  @override
  late final GeneratedColumn<int> lockedAt = GeneratedColumn<int>(
    'locked_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sentConfirmedAtMeta = const VerificationMeta(
    'sentConfirmedAt',
  );
  @override
  late final GeneratedColumn<int> sentConfirmedAt = GeneratedColumn<int>(
    'sent_confirmed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    stafId,
    tahun,
    bulan,
    status,
    catatan,
    revisi,
    snapshotNama,
    snapshotJabatan,
    snapshotNamaProgram,
    snapshotLokasiKerja,
    snapshotNamaPimpinan,
    snapshotCatatan,
    lockedAt,
    sentConfirmedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bulans';
  @override
  VerificationContext validateIntegrity(
    Insertable<Bulan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('staf_id')) {
      context.handle(
        _stafIdMeta,
        stafId.isAcceptableOrUnknown(data['staf_id']!, _stafIdMeta),
      );
    } else if (isInserting) {
      context.missing(_stafIdMeta);
    }
    if (data.containsKey('tahun')) {
      context.handle(
        _tahunMeta,
        tahun.isAcceptableOrUnknown(data['tahun']!, _tahunMeta),
      );
    } else if (isInserting) {
      context.missing(_tahunMeta);
    }
    if (data.containsKey('bulan')) {
      context.handle(
        _bulanMeta,
        bulan.isAcceptableOrUnknown(data['bulan']!, _bulanMeta),
      );
    } else if (isInserting) {
      context.missing(_bulanMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('revisi')) {
      context.handle(
        _revisiMeta,
        revisi.isAcceptableOrUnknown(data['revisi']!, _revisiMeta),
      );
    }
    if (data.containsKey('snapshot_nama')) {
      context.handle(
        _snapshotNamaMeta,
        snapshotNama.isAcceptableOrUnknown(
          data['snapshot_nama']!,
          _snapshotNamaMeta,
        ),
      );
    }
    if (data.containsKey('snapshot_jabatan')) {
      context.handle(
        _snapshotJabatanMeta,
        snapshotJabatan.isAcceptableOrUnknown(
          data['snapshot_jabatan']!,
          _snapshotJabatanMeta,
        ),
      );
    }
    if (data.containsKey('snapshot_nama_program')) {
      context.handle(
        _snapshotNamaProgramMeta,
        snapshotNamaProgram.isAcceptableOrUnknown(
          data['snapshot_nama_program']!,
          _snapshotNamaProgramMeta,
        ),
      );
    }
    if (data.containsKey('snapshot_lokasi_kerja')) {
      context.handle(
        _snapshotLokasiKerjaMeta,
        snapshotLokasiKerja.isAcceptableOrUnknown(
          data['snapshot_lokasi_kerja']!,
          _snapshotLokasiKerjaMeta,
        ),
      );
    }
    if (data.containsKey('snapshot_nama_pimpinan')) {
      context.handle(
        _snapshotNamaPimpinanMeta,
        snapshotNamaPimpinan.isAcceptableOrUnknown(
          data['snapshot_nama_pimpinan']!,
          _snapshotNamaPimpinanMeta,
        ),
      );
    }
    if (data.containsKey('snapshot_catatan')) {
      context.handle(
        _snapshotCatatanMeta,
        snapshotCatatan.isAcceptableOrUnknown(
          data['snapshot_catatan']!,
          _snapshotCatatanMeta,
        ),
      );
    }
    if (data.containsKey('locked_at')) {
      context.handle(
        _lockedAtMeta,
        lockedAt.isAcceptableOrUnknown(data['locked_at']!, _lockedAtMeta),
      );
    }
    if (data.containsKey('sent_confirmed_at')) {
      context.handle(
        _sentConfirmedAtMeta,
        sentConfirmedAt.isAcceptableOrUnknown(
          data['sent_confirmed_at']!,
          _sentConfirmedAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {stafId, tahun, bulan},
  ];
  @override
  Bulan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bulan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      stafId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}staf_id'],
      )!,
      tahun: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tahun'],
      )!,
      bulan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bulan'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      )!,
      revisi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revisi'],
      )!,
      snapshotNama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_nama'],
      ),
      snapshotJabatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_jabatan'],
      ),
      snapshotNamaProgram: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_nama_program'],
      ),
      snapshotLokasiKerja: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_lokasi_kerja'],
      ),
      snapshotNamaPimpinan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_nama_pimpinan'],
      ),
      snapshotCatatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_catatan'],
      ),
      lockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}locked_at'],
      ),
      sentConfirmedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sent_confirmed_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BulansTable createAlias(String alias) {
    return $BulansTable(attachedDatabase, alias);
  }
}

class Bulan extends DataClass implements Insertable<Bulan> {
  final String id;
  final String stafId;
  final int tahun;
  final int bulan;
  final String status;
  final String catatan;
  final int revisi;
  final String? snapshotNama;
  final String? snapshotJabatan;
  final String? snapshotNamaProgram;
  final String? snapshotLokasiKerja;
  final String? snapshotNamaPimpinan;
  final String? snapshotCatatan;
  final int? lockedAt;
  final int? sentConfirmedAt;
  final int createdAt;
  final int updatedAt;
  const Bulan({
    required this.id,
    required this.stafId,
    required this.tahun,
    required this.bulan,
    required this.status,
    required this.catatan,
    required this.revisi,
    this.snapshotNama,
    this.snapshotJabatan,
    this.snapshotNamaProgram,
    this.snapshotLokasiKerja,
    this.snapshotNamaPimpinan,
    this.snapshotCatatan,
    this.lockedAt,
    this.sentConfirmedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['staf_id'] = Variable<String>(stafId);
    map['tahun'] = Variable<int>(tahun);
    map['bulan'] = Variable<int>(bulan);
    map['status'] = Variable<String>(status);
    map['catatan'] = Variable<String>(catatan);
    map['revisi'] = Variable<int>(revisi);
    if (!nullToAbsent || snapshotNama != null) {
      map['snapshot_nama'] = Variable<String>(snapshotNama);
    }
    if (!nullToAbsent || snapshotJabatan != null) {
      map['snapshot_jabatan'] = Variable<String>(snapshotJabatan);
    }
    if (!nullToAbsent || snapshotNamaProgram != null) {
      map['snapshot_nama_program'] = Variable<String>(snapshotNamaProgram);
    }
    if (!nullToAbsent || snapshotLokasiKerja != null) {
      map['snapshot_lokasi_kerja'] = Variable<String>(snapshotLokasiKerja);
    }
    if (!nullToAbsent || snapshotNamaPimpinan != null) {
      map['snapshot_nama_pimpinan'] = Variable<String>(snapshotNamaPimpinan);
    }
    if (!nullToAbsent || snapshotCatatan != null) {
      map['snapshot_catatan'] = Variable<String>(snapshotCatatan);
    }
    if (!nullToAbsent || lockedAt != null) {
      map['locked_at'] = Variable<int>(lockedAt);
    }
    if (!nullToAbsent || sentConfirmedAt != null) {
      map['sent_confirmed_at'] = Variable<int>(sentConfirmedAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  BulansCompanion toCompanion(bool nullToAbsent) {
    return BulansCompanion(
      id: Value(id),
      stafId: Value(stafId),
      tahun: Value(tahun),
      bulan: Value(bulan),
      status: Value(status),
      catatan: Value(catatan),
      revisi: Value(revisi),
      snapshotNama: snapshotNama == null && nullToAbsent
          ? const Value.absent()
          : Value(snapshotNama),
      snapshotJabatan: snapshotJabatan == null && nullToAbsent
          ? const Value.absent()
          : Value(snapshotJabatan),
      snapshotNamaProgram: snapshotNamaProgram == null && nullToAbsent
          ? const Value.absent()
          : Value(snapshotNamaProgram),
      snapshotLokasiKerja: snapshotLokasiKerja == null && nullToAbsent
          ? const Value.absent()
          : Value(snapshotLokasiKerja),
      snapshotNamaPimpinan: snapshotNamaPimpinan == null && nullToAbsent
          ? const Value.absent()
          : Value(snapshotNamaPimpinan),
      snapshotCatatan: snapshotCatatan == null && nullToAbsent
          ? const Value.absent()
          : Value(snapshotCatatan),
      lockedAt: lockedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lockedAt),
      sentConfirmedAt: sentConfirmedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(sentConfirmedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Bulan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bulan(
      id: serializer.fromJson<String>(json['id']),
      stafId: serializer.fromJson<String>(json['stafId']),
      tahun: serializer.fromJson<int>(json['tahun']),
      bulan: serializer.fromJson<int>(json['bulan']),
      status: serializer.fromJson<String>(json['status']),
      catatan: serializer.fromJson<String>(json['catatan']),
      revisi: serializer.fromJson<int>(json['revisi']),
      snapshotNama: serializer.fromJson<String?>(json['snapshotNama']),
      snapshotJabatan: serializer.fromJson<String?>(json['snapshotJabatan']),
      snapshotNamaProgram: serializer.fromJson<String?>(
        json['snapshotNamaProgram'],
      ),
      snapshotLokasiKerja: serializer.fromJson<String?>(
        json['snapshotLokasiKerja'],
      ),
      snapshotNamaPimpinan: serializer.fromJson<String?>(
        json['snapshotNamaPimpinan'],
      ),
      snapshotCatatan: serializer.fromJson<String?>(json['snapshotCatatan']),
      lockedAt: serializer.fromJson<int?>(json['lockedAt']),
      sentConfirmedAt: serializer.fromJson<int?>(json['sentConfirmedAt']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'stafId': serializer.toJson<String>(stafId),
      'tahun': serializer.toJson<int>(tahun),
      'bulan': serializer.toJson<int>(bulan),
      'status': serializer.toJson<String>(status),
      'catatan': serializer.toJson<String>(catatan),
      'revisi': serializer.toJson<int>(revisi),
      'snapshotNama': serializer.toJson<String?>(snapshotNama),
      'snapshotJabatan': serializer.toJson<String?>(snapshotJabatan),
      'snapshotNamaProgram': serializer.toJson<String?>(snapshotNamaProgram),
      'snapshotLokasiKerja': serializer.toJson<String?>(snapshotLokasiKerja),
      'snapshotNamaPimpinan': serializer.toJson<String?>(snapshotNamaPimpinan),
      'snapshotCatatan': serializer.toJson<String?>(snapshotCatatan),
      'lockedAt': serializer.toJson<int?>(lockedAt),
      'sentConfirmedAt': serializer.toJson<int?>(sentConfirmedAt),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Bulan copyWith({
    String? id,
    String? stafId,
    int? tahun,
    int? bulan,
    String? status,
    String? catatan,
    int? revisi,
    Value<String?> snapshotNama = const Value.absent(),
    Value<String?> snapshotJabatan = const Value.absent(),
    Value<String?> snapshotNamaProgram = const Value.absent(),
    Value<String?> snapshotLokasiKerja = const Value.absent(),
    Value<String?> snapshotNamaPimpinan = const Value.absent(),
    Value<String?> snapshotCatatan = const Value.absent(),
    Value<int?> lockedAt = const Value.absent(),
    Value<int?> sentConfirmedAt = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => Bulan(
    id: id ?? this.id,
    stafId: stafId ?? this.stafId,
    tahun: tahun ?? this.tahun,
    bulan: bulan ?? this.bulan,
    status: status ?? this.status,
    catatan: catatan ?? this.catatan,
    revisi: revisi ?? this.revisi,
    snapshotNama: snapshotNama.present ? snapshotNama.value : this.snapshotNama,
    snapshotJabatan: snapshotJabatan.present
        ? snapshotJabatan.value
        : this.snapshotJabatan,
    snapshotNamaProgram: snapshotNamaProgram.present
        ? snapshotNamaProgram.value
        : this.snapshotNamaProgram,
    snapshotLokasiKerja: snapshotLokasiKerja.present
        ? snapshotLokasiKerja.value
        : this.snapshotLokasiKerja,
    snapshotNamaPimpinan: snapshotNamaPimpinan.present
        ? snapshotNamaPimpinan.value
        : this.snapshotNamaPimpinan,
    snapshotCatatan: snapshotCatatan.present
        ? snapshotCatatan.value
        : this.snapshotCatatan,
    lockedAt: lockedAt.present ? lockedAt.value : this.lockedAt,
    sentConfirmedAt: sentConfirmedAt.present
        ? sentConfirmedAt.value
        : this.sentConfirmedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Bulan copyWithCompanion(BulansCompanion data) {
    return Bulan(
      id: data.id.present ? data.id.value : this.id,
      stafId: data.stafId.present ? data.stafId.value : this.stafId,
      tahun: data.tahun.present ? data.tahun.value : this.tahun,
      bulan: data.bulan.present ? data.bulan.value : this.bulan,
      status: data.status.present ? data.status.value : this.status,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      revisi: data.revisi.present ? data.revisi.value : this.revisi,
      snapshotNama: data.snapshotNama.present
          ? data.snapshotNama.value
          : this.snapshotNama,
      snapshotJabatan: data.snapshotJabatan.present
          ? data.snapshotJabatan.value
          : this.snapshotJabatan,
      snapshotNamaProgram: data.snapshotNamaProgram.present
          ? data.snapshotNamaProgram.value
          : this.snapshotNamaProgram,
      snapshotLokasiKerja: data.snapshotLokasiKerja.present
          ? data.snapshotLokasiKerja.value
          : this.snapshotLokasiKerja,
      snapshotNamaPimpinan: data.snapshotNamaPimpinan.present
          ? data.snapshotNamaPimpinan.value
          : this.snapshotNamaPimpinan,
      snapshotCatatan: data.snapshotCatatan.present
          ? data.snapshotCatatan.value
          : this.snapshotCatatan,
      lockedAt: data.lockedAt.present ? data.lockedAt.value : this.lockedAt,
      sentConfirmedAt: data.sentConfirmedAt.present
          ? data.sentConfirmedAt.value
          : this.sentConfirmedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bulan(')
          ..write('id: $id, ')
          ..write('stafId: $stafId, ')
          ..write('tahun: $tahun, ')
          ..write('bulan: $bulan, ')
          ..write('status: $status, ')
          ..write('catatan: $catatan, ')
          ..write('revisi: $revisi, ')
          ..write('snapshotNama: $snapshotNama, ')
          ..write('snapshotJabatan: $snapshotJabatan, ')
          ..write('snapshotNamaProgram: $snapshotNamaProgram, ')
          ..write('snapshotLokasiKerja: $snapshotLokasiKerja, ')
          ..write('snapshotNamaPimpinan: $snapshotNamaPimpinan, ')
          ..write('snapshotCatatan: $snapshotCatatan, ')
          ..write('lockedAt: $lockedAt, ')
          ..write('sentConfirmedAt: $sentConfirmedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    stafId,
    tahun,
    bulan,
    status,
    catatan,
    revisi,
    snapshotNama,
    snapshotJabatan,
    snapshotNamaProgram,
    snapshotLokasiKerja,
    snapshotNamaPimpinan,
    snapshotCatatan,
    lockedAt,
    sentConfirmedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bulan &&
          other.id == this.id &&
          other.stafId == this.stafId &&
          other.tahun == this.tahun &&
          other.bulan == this.bulan &&
          other.status == this.status &&
          other.catatan == this.catatan &&
          other.revisi == this.revisi &&
          other.snapshotNama == this.snapshotNama &&
          other.snapshotJabatan == this.snapshotJabatan &&
          other.snapshotNamaProgram == this.snapshotNamaProgram &&
          other.snapshotLokasiKerja == this.snapshotLokasiKerja &&
          other.snapshotNamaPimpinan == this.snapshotNamaPimpinan &&
          other.snapshotCatatan == this.snapshotCatatan &&
          other.lockedAt == this.lockedAt &&
          other.sentConfirmedAt == this.sentConfirmedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BulansCompanion extends UpdateCompanion<Bulan> {
  final Value<String> id;
  final Value<String> stafId;
  final Value<int> tahun;
  final Value<int> bulan;
  final Value<String> status;
  final Value<String> catatan;
  final Value<int> revisi;
  final Value<String?> snapshotNama;
  final Value<String?> snapshotJabatan;
  final Value<String?> snapshotNamaProgram;
  final Value<String?> snapshotLokasiKerja;
  final Value<String?> snapshotNamaPimpinan;
  final Value<String?> snapshotCatatan;
  final Value<int?> lockedAt;
  final Value<int?> sentConfirmedAt;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const BulansCompanion({
    this.id = const Value.absent(),
    this.stafId = const Value.absent(),
    this.tahun = const Value.absent(),
    this.bulan = const Value.absent(),
    this.status = const Value.absent(),
    this.catatan = const Value.absent(),
    this.revisi = const Value.absent(),
    this.snapshotNama = const Value.absent(),
    this.snapshotJabatan = const Value.absent(),
    this.snapshotNamaProgram = const Value.absent(),
    this.snapshotLokasiKerja = const Value.absent(),
    this.snapshotNamaPimpinan = const Value.absent(),
    this.snapshotCatatan = const Value.absent(),
    this.lockedAt = const Value.absent(),
    this.sentConfirmedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BulansCompanion.insert({
    required String id,
    required String stafId,
    required int tahun,
    required int bulan,
    this.status = const Value.absent(),
    this.catatan = const Value.absent(),
    this.revisi = const Value.absent(),
    this.snapshotNama = const Value.absent(),
    this.snapshotJabatan = const Value.absent(),
    this.snapshotNamaProgram = const Value.absent(),
    this.snapshotLokasiKerja = const Value.absent(),
    this.snapshotNamaPimpinan = const Value.absent(),
    this.snapshotCatatan = const Value.absent(),
    this.lockedAt = const Value.absent(),
    this.sentConfirmedAt = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       stafId = Value(stafId),
       tahun = Value(tahun),
       bulan = Value(bulan),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Bulan> custom({
    Expression<String>? id,
    Expression<String>? stafId,
    Expression<int>? tahun,
    Expression<int>? bulan,
    Expression<String>? status,
    Expression<String>? catatan,
    Expression<int>? revisi,
    Expression<String>? snapshotNama,
    Expression<String>? snapshotJabatan,
    Expression<String>? snapshotNamaProgram,
    Expression<String>? snapshotLokasiKerja,
    Expression<String>? snapshotNamaPimpinan,
    Expression<String>? snapshotCatatan,
    Expression<int>? lockedAt,
    Expression<int>? sentConfirmedAt,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (stafId != null) 'staf_id': stafId,
      if (tahun != null) 'tahun': tahun,
      if (bulan != null) 'bulan': bulan,
      if (status != null) 'status': status,
      if (catatan != null) 'catatan': catatan,
      if (revisi != null) 'revisi': revisi,
      if (snapshotNama != null) 'snapshot_nama': snapshotNama,
      if (snapshotJabatan != null) 'snapshot_jabatan': snapshotJabatan,
      if (snapshotNamaProgram != null)
        'snapshot_nama_program': snapshotNamaProgram,
      if (snapshotLokasiKerja != null)
        'snapshot_lokasi_kerja': snapshotLokasiKerja,
      if (snapshotNamaPimpinan != null)
        'snapshot_nama_pimpinan': snapshotNamaPimpinan,
      if (snapshotCatatan != null) 'snapshot_catatan': snapshotCatatan,
      if (lockedAt != null) 'locked_at': lockedAt,
      if (sentConfirmedAt != null) 'sent_confirmed_at': sentConfirmedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BulansCompanion copyWith({
    Value<String>? id,
    Value<String>? stafId,
    Value<int>? tahun,
    Value<int>? bulan,
    Value<String>? status,
    Value<String>? catatan,
    Value<int>? revisi,
    Value<String?>? snapshotNama,
    Value<String?>? snapshotJabatan,
    Value<String?>? snapshotNamaProgram,
    Value<String?>? snapshotLokasiKerja,
    Value<String?>? snapshotNamaPimpinan,
    Value<String?>? snapshotCatatan,
    Value<int?>? lockedAt,
    Value<int?>? sentConfirmedAt,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return BulansCompanion(
      id: id ?? this.id,
      stafId: stafId ?? this.stafId,
      tahun: tahun ?? this.tahun,
      bulan: bulan ?? this.bulan,
      status: status ?? this.status,
      catatan: catatan ?? this.catatan,
      revisi: revisi ?? this.revisi,
      snapshotNama: snapshotNama ?? this.snapshotNama,
      snapshotJabatan: snapshotJabatan ?? this.snapshotJabatan,
      snapshotNamaProgram: snapshotNamaProgram ?? this.snapshotNamaProgram,
      snapshotLokasiKerja: snapshotLokasiKerja ?? this.snapshotLokasiKerja,
      snapshotNamaPimpinan: snapshotNamaPimpinan ?? this.snapshotNamaPimpinan,
      snapshotCatatan: snapshotCatatan ?? this.snapshotCatatan,
      lockedAt: lockedAt ?? this.lockedAt,
      sentConfirmedAt: sentConfirmedAt ?? this.sentConfirmedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (stafId.present) {
      map['staf_id'] = Variable<String>(stafId.value);
    }
    if (tahun.present) {
      map['tahun'] = Variable<int>(tahun.value);
    }
    if (bulan.present) {
      map['bulan'] = Variable<int>(bulan.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (revisi.present) {
      map['revisi'] = Variable<int>(revisi.value);
    }
    if (snapshotNama.present) {
      map['snapshot_nama'] = Variable<String>(snapshotNama.value);
    }
    if (snapshotJabatan.present) {
      map['snapshot_jabatan'] = Variable<String>(snapshotJabatan.value);
    }
    if (snapshotNamaProgram.present) {
      map['snapshot_nama_program'] = Variable<String>(
        snapshotNamaProgram.value,
      );
    }
    if (snapshotLokasiKerja.present) {
      map['snapshot_lokasi_kerja'] = Variable<String>(
        snapshotLokasiKerja.value,
      );
    }
    if (snapshotNamaPimpinan.present) {
      map['snapshot_nama_pimpinan'] = Variable<String>(
        snapshotNamaPimpinan.value,
      );
    }
    if (snapshotCatatan.present) {
      map['snapshot_catatan'] = Variable<String>(snapshotCatatan.value);
    }
    if (lockedAt.present) {
      map['locked_at'] = Variable<int>(lockedAt.value);
    }
    if (sentConfirmedAt.present) {
      map['sent_confirmed_at'] = Variable<int>(sentConfirmedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BulansCompanion(')
          ..write('id: $id, ')
          ..write('stafId: $stafId, ')
          ..write('tahun: $tahun, ')
          ..write('bulan: $bulan, ')
          ..write('status: $status, ')
          ..write('catatan: $catatan, ')
          ..write('revisi: $revisi, ')
          ..write('snapshotNama: $snapshotNama, ')
          ..write('snapshotJabatan: $snapshotJabatan, ')
          ..write('snapshotNamaProgram: $snapshotNamaProgram, ')
          ..write('snapshotLokasiKerja: $snapshotLokasiKerja, ')
          ..write('snapshotNamaPimpinan: $snapshotNamaPimpinan, ')
          ..write('snapshotCatatan: $snapshotCatatan, ')
          ..write('lockedAt: $lockedAt, ')
          ..write('sentConfirmedAt: $sentConfirmedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EntriTable extends Entri with TableInfo<$EntriTable, EntriData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EntriTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bulanIdMeta = const VerificationMeta(
    'bulanId',
  );
  @override
  late final GeneratedColumn<String> bulanId = GeneratedColumn<String>(
    'bulan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stafIdMeta = const VerificationMeta('stafId');
  @override
  late final GeneratedColumn<String> stafId = GeneratedColumn<String>(
    'staf_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisEntriMeta = const VerificationMeta(
    'jenisEntri',
  );
  @override
  late final GeneratedColumn<String> jenisEntri = GeneratedColumn<String>(
    'jenis_entri',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<String> tanggal = GeneratedColumn<String>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kategoriMeta = const VerificationMeta(
    'kategori',
  );
  @override
  late final GeneratedColumn<String> kategori = GeneratedColumn<String>(
    'kategori',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uraianMeta = const VerificationMeta('uraian');
  @override
  late final GeneratedColumn<String> uraian = GeneratedColumn<String>(
    'uraian',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lokasiMeta = const VerificationMeta('lokasi');
  @override
  late final GeneratedColumn<String> lokasi = GeneratedColumn<String>(
    'lokasi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kelompokIdMeta = const VerificationMeta(
    'kelompokId',
  );
  @override
  late final GeneratedColumn<String> kelompokId = GeneratedColumn<String>(
    'kelompok_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mulaiMenitMeta = const VerificationMeta(
    'mulaiMenit',
  );
  @override
  late final GeneratedColumn<int> mulaiMenit = GeneratedColumn<int>(
    'mulai_menit',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _selesaiMenitMeta = const VerificationMeta(
    'selesaiMenit',
  );
  @override
  late final GeneratedColumn<int> selesaiMenit = GeneratedColumn<int>(
    'selesai_menit',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bulanId,
    stafId,
    jenisEntri,
    tanggal,
    kategori,
    uraian,
    keterangan,
    lokasi,
    kelompokId,
    mulaiMenit,
    selesaiMenit,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'entri';
  @override
  VerificationContext validateIntegrity(
    Insertable<EntriData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('bulan_id')) {
      context.handle(
        _bulanIdMeta,
        bulanId.isAcceptableOrUnknown(data['bulan_id']!, _bulanIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bulanIdMeta);
    }
    if (data.containsKey('staf_id')) {
      context.handle(
        _stafIdMeta,
        stafId.isAcceptableOrUnknown(data['staf_id']!, _stafIdMeta),
      );
    } else if (isInserting) {
      context.missing(_stafIdMeta);
    }
    if (data.containsKey('jenis_entri')) {
      context.handle(
        _jenisEntriMeta,
        jenisEntri.isAcceptableOrUnknown(data['jenis_entri']!, _jenisEntriMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisEntriMeta);
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('kategori')) {
      context.handle(
        _kategoriMeta,
        kategori.isAcceptableOrUnknown(data['kategori']!, _kategoriMeta),
      );
    } else if (isInserting) {
      context.missing(_kategoriMeta);
    }
    if (data.containsKey('uraian')) {
      context.handle(
        _uraianMeta,
        uraian.isAcceptableOrUnknown(data['uraian']!, _uraianMeta),
      );
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    if (data.containsKey('lokasi')) {
      context.handle(
        _lokasiMeta,
        lokasi.isAcceptableOrUnknown(data['lokasi']!, _lokasiMeta),
      );
    }
    if (data.containsKey('kelompok_id')) {
      context.handle(
        _kelompokIdMeta,
        kelompokId.isAcceptableOrUnknown(data['kelompok_id']!, _kelompokIdMeta),
      );
    }
    if (data.containsKey('mulai_menit')) {
      context.handle(
        _mulaiMenitMeta,
        mulaiMenit.isAcceptableOrUnknown(data['mulai_menit']!, _mulaiMenitMeta),
      );
    }
    if (data.containsKey('selesai_menit')) {
      context.handle(
        _selesaiMenitMeta,
        selesaiMenit.isAcceptableOrUnknown(
          data['selesai_menit']!,
          _selesaiMenitMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EntriData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EntriData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      bulanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bulan_id'],
      )!,
      stafId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}staf_id'],
      )!,
      jenisEntri: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis_entri'],
      )!,
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tanggal'],
      )!,
      kategori: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori'],
      )!,
      uraian: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uraian'],
      ),
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      ),
      lokasi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lokasi'],
      ),
      kelompokId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kelompok_id'],
      ),
      mulaiMenit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mulai_menit'],
      ),
      selesaiMenit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selesai_menit'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $EntriTable createAlias(String alias) {
    return $EntriTable(attachedDatabase, alias);
  }
}

class EntriData extends DataClass implements Insertable<EntriData> {
  final String id;
  final String bulanId;
  final String stafId;
  final String jenisEntri;
  final String tanggal;
  final String kategori;
  final String? uraian;
  final String? keterangan;
  final String? lokasi;
  final String? kelompokId;
  final int? mulaiMenit;
  final int? selesaiMenit;
  final int createdAt;
  final int updatedAt;
  const EntriData({
    required this.id,
    required this.bulanId,
    required this.stafId,
    required this.jenisEntri,
    required this.tanggal,
    required this.kategori,
    this.uraian,
    this.keterangan,
    this.lokasi,
    this.kelompokId,
    this.mulaiMenit,
    this.selesaiMenit,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['bulan_id'] = Variable<String>(bulanId);
    map['staf_id'] = Variable<String>(stafId);
    map['jenis_entri'] = Variable<String>(jenisEntri);
    map['tanggal'] = Variable<String>(tanggal);
    map['kategori'] = Variable<String>(kategori);
    if (!nullToAbsent || uraian != null) {
      map['uraian'] = Variable<String>(uraian);
    }
    if (!nullToAbsent || keterangan != null) {
      map['keterangan'] = Variable<String>(keterangan);
    }
    if (!nullToAbsent || lokasi != null) {
      map['lokasi'] = Variable<String>(lokasi);
    }
    if (!nullToAbsent || kelompokId != null) {
      map['kelompok_id'] = Variable<String>(kelompokId);
    }
    if (!nullToAbsent || mulaiMenit != null) {
      map['mulai_menit'] = Variable<int>(mulaiMenit);
    }
    if (!nullToAbsent || selesaiMenit != null) {
      map['selesai_menit'] = Variable<int>(selesaiMenit);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  EntriCompanion toCompanion(bool nullToAbsent) {
    return EntriCompanion(
      id: Value(id),
      bulanId: Value(bulanId),
      stafId: Value(stafId),
      jenisEntri: Value(jenisEntri),
      tanggal: Value(tanggal),
      kategori: Value(kategori),
      uraian: uraian == null && nullToAbsent
          ? const Value.absent()
          : Value(uraian),
      keterangan: keterangan == null && nullToAbsent
          ? const Value.absent()
          : Value(keterangan),
      lokasi: lokasi == null && nullToAbsent
          ? const Value.absent()
          : Value(lokasi),
      kelompokId: kelompokId == null && nullToAbsent
          ? const Value.absent()
          : Value(kelompokId),
      mulaiMenit: mulaiMenit == null && nullToAbsent
          ? const Value.absent()
          : Value(mulaiMenit),
      selesaiMenit: selesaiMenit == null && nullToAbsent
          ? const Value.absent()
          : Value(selesaiMenit),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory EntriData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EntriData(
      id: serializer.fromJson<String>(json['id']),
      bulanId: serializer.fromJson<String>(json['bulanId']),
      stafId: serializer.fromJson<String>(json['stafId']),
      jenisEntri: serializer.fromJson<String>(json['jenisEntri']),
      tanggal: serializer.fromJson<String>(json['tanggal']),
      kategori: serializer.fromJson<String>(json['kategori']),
      uraian: serializer.fromJson<String?>(json['uraian']),
      keterangan: serializer.fromJson<String?>(json['keterangan']),
      lokasi: serializer.fromJson<String?>(json['lokasi']),
      kelompokId: serializer.fromJson<String?>(json['kelompokId']),
      mulaiMenit: serializer.fromJson<int?>(json['mulaiMenit']),
      selesaiMenit: serializer.fromJson<int?>(json['selesaiMenit']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'bulanId': serializer.toJson<String>(bulanId),
      'stafId': serializer.toJson<String>(stafId),
      'jenisEntri': serializer.toJson<String>(jenisEntri),
      'tanggal': serializer.toJson<String>(tanggal),
      'kategori': serializer.toJson<String>(kategori),
      'uraian': serializer.toJson<String?>(uraian),
      'keterangan': serializer.toJson<String?>(keterangan),
      'lokasi': serializer.toJson<String?>(lokasi),
      'kelompokId': serializer.toJson<String?>(kelompokId),
      'mulaiMenit': serializer.toJson<int?>(mulaiMenit),
      'selesaiMenit': serializer.toJson<int?>(selesaiMenit),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  EntriData copyWith({
    String? id,
    String? bulanId,
    String? stafId,
    String? jenisEntri,
    String? tanggal,
    String? kategori,
    Value<String?> uraian = const Value.absent(),
    Value<String?> keterangan = const Value.absent(),
    Value<String?> lokasi = const Value.absent(),
    Value<String?> kelompokId = const Value.absent(),
    Value<int?> mulaiMenit = const Value.absent(),
    Value<int?> selesaiMenit = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => EntriData(
    id: id ?? this.id,
    bulanId: bulanId ?? this.bulanId,
    stafId: stafId ?? this.stafId,
    jenisEntri: jenisEntri ?? this.jenisEntri,
    tanggal: tanggal ?? this.tanggal,
    kategori: kategori ?? this.kategori,
    uraian: uraian.present ? uraian.value : this.uraian,
    keterangan: keterangan.present ? keterangan.value : this.keterangan,
    lokasi: lokasi.present ? lokasi.value : this.lokasi,
    kelompokId: kelompokId.present ? kelompokId.value : this.kelompokId,
    mulaiMenit: mulaiMenit.present ? mulaiMenit.value : this.mulaiMenit,
    selesaiMenit: selesaiMenit.present ? selesaiMenit.value : this.selesaiMenit,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  EntriData copyWithCompanion(EntriCompanion data) {
    return EntriData(
      id: data.id.present ? data.id.value : this.id,
      bulanId: data.bulanId.present ? data.bulanId.value : this.bulanId,
      stafId: data.stafId.present ? data.stafId.value : this.stafId,
      jenisEntri: data.jenisEntri.present
          ? data.jenisEntri.value
          : this.jenisEntri,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      kategori: data.kategori.present ? data.kategori.value : this.kategori,
      uraian: data.uraian.present ? data.uraian.value : this.uraian,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
      lokasi: data.lokasi.present ? data.lokasi.value : this.lokasi,
      kelompokId: data.kelompokId.present
          ? data.kelompokId.value
          : this.kelompokId,
      mulaiMenit: data.mulaiMenit.present
          ? data.mulaiMenit.value
          : this.mulaiMenit,
      selesaiMenit: data.selesaiMenit.present
          ? data.selesaiMenit.value
          : this.selesaiMenit,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EntriData(')
          ..write('id: $id, ')
          ..write('bulanId: $bulanId, ')
          ..write('stafId: $stafId, ')
          ..write('jenisEntri: $jenisEntri, ')
          ..write('tanggal: $tanggal, ')
          ..write('kategori: $kategori, ')
          ..write('uraian: $uraian, ')
          ..write('keterangan: $keterangan, ')
          ..write('lokasi: $lokasi, ')
          ..write('kelompokId: $kelompokId, ')
          ..write('mulaiMenit: $mulaiMenit, ')
          ..write('selesaiMenit: $selesaiMenit, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    bulanId,
    stafId,
    jenisEntri,
    tanggal,
    kategori,
    uraian,
    keterangan,
    lokasi,
    kelompokId,
    mulaiMenit,
    selesaiMenit,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EntriData &&
          other.id == this.id &&
          other.bulanId == this.bulanId &&
          other.stafId == this.stafId &&
          other.jenisEntri == this.jenisEntri &&
          other.tanggal == this.tanggal &&
          other.kategori == this.kategori &&
          other.uraian == this.uraian &&
          other.keterangan == this.keterangan &&
          other.lokasi == this.lokasi &&
          other.kelompokId == this.kelompokId &&
          other.mulaiMenit == this.mulaiMenit &&
          other.selesaiMenit == this.selesaiMenit &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class EntriCompanion extends UpdateCompanion<EntriData> {
  final Value<String> id;
  final Value<String> bulanId;
  final Value<String> stafId;
  final Value<String> jenisEntri;
  final Value<String> tanggal;
  final Value<String> kategori;
  final Value<String?> uraian;
  final Value<String?> keterangan;
  final Value<String?> lokasi;
  final Value<String?> kelompokId;
  final Value<int?> mulaiMenit;
  final Value<int?> selesaiMenit;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const EntriCompanion({
    this.id = const Value.absent(),
    this.bulanId = const Value.absent(),
    this.stafId = const Value.absent(),
    this.jenisEntri = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.kategori = const Value.absent(),
    this.uraian = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.lokasi = const Value.absent(),
    this.kelompokId = const Value.absent(),
    this.mulaiMenit = const Value.absent(),
    this.selesaiMenit = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EntriCompanion.insert({
    required String id,
    required String bulanId,
    required String stafId,
    required String jenisEntri,
    required String tanggal,
    required String kategori,
    this.uraian = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.lokasi = const Value.absent(),
    this.kelompokId = const Value.absent(),
    this.mulaiMenit = const Value.absent(),
    this.selesaiMenit = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       bulanId = Value(bulanId),
       stafId = Value(stafId),
       jenisEntri = Value(jenisEntri),
       tanggal = Value(tanggal),
       kategori = Value(kategori),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<EntriData> custom({
    Expression<String>? id,
    Expression<String>? bulanId,
    Expression<String>? stafId,
    Expression<String>? jenisEntri,
    Expression<String>? tanggal,
    Expression<String>? kategori,
    Expression<String>? uraian,
    Expression<String>? keterangan,
    Expression<String>? lokasi,
    Expression<String>? kelompokId,
    Expression<int>? mulaiMenit,
    Expression<int>? selesaiMenit,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bulanId != null) 'bulan_id': bulanId,
      if (stafId != null) 'staf_id': stafId,
      if (jenisEntri != null) 'jenis_entri': jenisEntri,
      if (tanggal != null) 'tanggal': tanggal,
      if (kategori != null) 'kategori': kategori,
      if (uraian != null) 'uraian': uraian,
      if (keterangan != null) 'keterangan': keterangan,
      if (lokasi != null) 'lokasi': lokasi,
      if (kelompokId != null) 'kelompok_id': kelompokId,
      if (mulaiMenit != null) 'mulai_menit': mulaiMenit,
      if (selesaiMenit != null) 'selesai_menit': selesaiMenit,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EntriCompanion copyWith({
    Value<String>? id,
    Value<String>? bulanId,
    Value<String>? stafId,
    Value<String>? jenisEntri,
    Value<String>? tanggal,
    Value<String>? kategori,
    Value<String?>? uraian,
    Value<String?>? keterangan,
    Value<String?>? lokasi,
    Value<String?>? kelompokId,
    Value<int?>? mulaiMenit,
    Value<int?>? selesaiMenit,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return EntriCompanion(
      id: id ?? this.id,
      bulanId: bulanId ?? this.bulanId,
      stafId: stafId ?? this.stafId,
      jenisEntri: jenisEntri ?? this.jenisEntri,
      tanggal: tanggal ?? this.tanggal,
      kategori: kategori ?? this.kategori,
      uraian: uraian ?? this.uraian,
      keterangan: keterangan ?? this.keterangan,
      lokasi: lokasi ?? this.lokasi,
      kelompokId: kelompokId ?? this.kelompokId,
      mulaiMenit: mulaiMenit ?? this.mulaiMenit,
      selesaiMenit: selesaiMenit ?? this.selesaiMenit,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (bulanId.present) {
      map['bulan_id'] = Variable<String>(bulanId.value);
    }
    if (stafId.present) {
      map['staf_id'] = Variable<String>(stafId.value);
    }
    if (jenisEntri.present) {
      map['jenis_entri'] = Variable<String>(jenisEntri.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<String>(tanggal.value);
    }
    if (kategori.present) {
      map['kategori'] = Variable<String>(kategori.value);
    }
    if (uraian.present) {
      map['uraian'] = Variable<String>(uraian.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (lokasi.present) {
      map['lokasi'] = Variable<String>(lokasi.value);
    }
    if (kelompokId.present) {
      map['kelompok_id'] = Variable<String>(kelompokId.value);
    }
    if (mulaiMenit.present) {
      map['mulai_menit'] = Variable<int>(mulaiMenit.value);
    }
    if (selesaiMenit.present) {
      map['selesai_menit'] = Variable<int>(selesaiMenit.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EntriCompanion(')
          ..write('id: $id, ')
          ..write('bulanId: $bulanId, ')
          ..write('stafId: $stafId, ')
          ..write('jenisEntri: $jenisEntri, ')
          ..write('tanggal: $tanggal, ')
          ..write('kategori: $kategori, ')
          ..write('uraian: $uraian, ')
          ..write('keterangan: $keterangan, ')
          ..write('lokasi: $lokasi, ')
          ..write('kelompokId: $kelompokId, ')
          ..write('mulaiMenit: $mulaiMenit, ')
          ..write('selesaiMenit: $selesaiMenit, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RiwayatStatusTable extends RiwayatStatus
    with TableInfo<$RiwayatStatusTable, RiwayatStatusData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RiwayatStatusTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bulanIdMeta = const VerificationMeta(
    'bulanId',
  );
  @override
  late final GeneratedColumn<String> bulanId = GeneratedColumn<String>(
    'bulan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stafIdMeta = const VerificationMeta('stafId');
  @override
  late final GeneratedColumn<String> stafId = GeneratedColumn<String>(
    'staf_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peristiwaMeta = const VerificationMeta(
    'peristiwa',
  );
  @override
  late final GeneratedColumn<String> peristiwa = GeneratedColumn<String>(
    'peristiwa',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisiMeta = const VerificationMeta('revisi');
  @override
  late final GeneratedColumn<int> revisi = GeneratedColumn<int>(
    'revisi',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
    'detail',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bulanId,
    stafId,
    peristiwa,
    revisi,
    detail,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'riwayat_status';
  @override
  VerificationContext validateIntegrity(
    Insertable<RiwayatStatusData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('bulan_id')) {
      context.handle(
        _bulanIdMeta,
        bulanId.isAcceptableOrUnknown(data['bulan_id']!, _bulanIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bulanIdMeta);
    }
    if (data.containsKey('staf_id')) {
      context.handle(
        _stafIdMeta,
        stafId.isAcceptableOrUnknown(data['staf_id']!, _stafIdMeta),
      );
    } else if (isInserting) {
      context.missing(_stafIdMeta);
    }
    if (data.containsKey('peristiwa')) {
      context.handle(
        _peristiwaMeta,
        peristiwa.isAcceptableOrUnknown(data['peristiwa']!, _peristiwaMeta),
      );
    } else if (isInserting) {
      context.missing(_peristiwaMeta);
    }
    if (data.containsKey('revisi')) {
      context.handle(
        _revisiMeta,
        revisi.isAcceptableOrUnknown(data['revisi']!, _revisiMeta),
      );
    } else if (isInserting) {
      context.missing(_revisiMeta);
    }
    if (data.containsKey('detail')) {
      context.handle(
        _detailMeta,
        detail.isAcceptableOrUnknown(data['detail']!, _detailMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RiwayatStatusData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RiwayatStatusData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      bulanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bulan_id'],
      )!,
      stafId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}staf_id'],
      )!,
      peristiwa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peristiwa'],
      )!,
      revisi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revisi'],
      )!,
      detail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $RiwayatStatusTable createAlias(String alias) {
    return $RiwayatStatusTable(attachedDatabase, alias);
  }
}

class RiwayatStatusData extends DataClass
    implements Insertable<RiwayatStatusData> {
  final String id;
  final String bulanId;
  final String stafId;
  final String peristiwa;
  final int revisi;
  final String? detail;
  final int createdAt;
  const RiwayatStatusData({
    required this.id,
    required this.bulanId,
    required this.stafId,
    required this.peristiwa,
    required this.revisi,
    this.detail,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['bulan_id'] = Variable<String>(bulanId);
    map['staf_id'] = Variable<String>(stafId);
    map['peristiwa'] = Variable<String>(peristiwa);
    map['revisi'] = Variable<int>(revisi);
    if (!nullToAbsent || detail != null) {
      map['detail'] = Variable<String>(detail);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  RiwayatStatusCompanion toCompanion(bool nullToAbsent) {
    return RiwayatStatusCompanion(
      id: Value(id),
      bulanId: Value(bulanId),
      stafId: Value(stafId),
      peristiwa: Value(peristiwa),
      revisi: Value(revisi),
      detail: detail == null && nullToAbsent
          ? const Value.absent()
          : Value(detail),
      createdAt: Value(createdAt),
    );
  }

  factory RiwayatStatusData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RiwayatStatusData(
      id: serializer.fromJson<String>(json['id']),
      bulanId: serializer.fromJson<String>(json['bulanId']),
      stafId: serializer.fromJson<String>(json['stafId']),
      peristiwa: serializer.fromJson<String>(json['peristiwa']),
      revisi: serializer.fromJson<int>(json['revisi']),
      detail: serializer.fromJson<String?>(json['detail']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'bulanId': serializer.toJson<String>(bulanId),
      'stafId': serializer.toJson<String>(stafId),
      'peristiwa': serializer.toJson<String>(peristiwa),
      'revisi': serializer.toJson<int>(revisi),
      'detail': serializer.toJson<String?>(detail),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  RiwayatStatusData copyWith({
    String? id,
    String? bulanId,
    String? stafId,
    String? peristiwa,
    int? revisi,
    Value<String?> detail = const Value.absent(),
    int? createdAt,
  }) => RiwayatStatusData(
    id: id ?? this.id,
    bulanId: bulanId ?? this.bulanId,
    stafId: stafId ?? this.stafId,
    peristiwa: peristiwa ?? this.peristiwa,
    revisi: revisi ?? this.revisi,
    detail: detail.present ? detail.value : this.detail,
    createdAt: createdAt ?? this.createdAt,
  );
  RiwayatStatusData copyWithCompanion(RiwayatStatusCompanion data) {
    return RiwayatStatusData(
      id: data.id.present ? data.id.value : this.id,
      bulanId: data.bulanId.present ? data.bulanId.value : this.bulanId,
      stafId: data.stafId.present ? data.stafId.value : this.stafId,
      peristiwa: data.peristiwa.present ? data.peristiwa.value : this.peristiwa,
      revisi: data.revisi.present ? data.revisi.value : this.revisi,
      detail: data.detail.present ? data.detail.value : this.detail,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RiwayatStatusData(')
          ..write('id: $id, ')
          ..write('bulanId: $bulanId, ')
          ..write('stafId: $stafId, ')
          ..write('peristiwa: $peristiwa, ')
          ..write('revisi: $revisi, ')
          ..write('detail: $detail, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, bulanId, stafId, peristiwa, revisi, detail, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RiwayatStatusData &&
          other.id == this.id &&
          other.bulanId == this.bulanId &&
          other.stafId == this.stafId &&
          other.peristiwa == this.peristiwa &&
          other.revisi == this.revisi &&
          other.detail == this.detail &&
          other.createdAt == this.createdAt);
}

class RiwayatStatusCompanion extends UpdateCompanion<RiwayatStatusData> {
  final Value<String> id;
  final Value<String> bulanId;
  final Value<String> stafId;
  final Value<String> peristiwa;
  final Value<int> revisi;
  final Value<String?> detail;
  final Value<int> createdAt;
  final Value<int> rowid;
  const RiwayatStatusCompanion({
    this.id = const Value.absent(),
    this.bulanId = const Value.absent(),
    this.stafId = const Value.absent(),
    this.peristiwa = const Value.absent(),
    this.revisi = const Value.absent(),
    this.detail = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RiwayatStatusCompanion.insert({
    required String id,
    required String bulanId,
    required String stafId,
    required String peristiwa,
    required int revisi,
    this.detail = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       bulanId = Value(bulanId),
       stafId = Value(stafId),
       peristiwa = Value(peristiwa),
       revisi = Value(revisi),
       createdAt = Value(createdAt);
  static Insertable<RiwayatStatusData> custom({
    Expression<String>? id,
    Expression<String>? bulanId,
    Expression<String>? stafId,
    Expression<String>? peristiwa,
    Expression<int>? revisi,
    Expression<String>? detail,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bulanId != null) 'bulan_id': bulanId,
      if (stafId != null) 'staf_id': stafId,
      if (peristiwa != null) 'peristiwa': peristiwa,
      if (revisi != null) 'revisi': revisi,
      if (detail != null) 'detail': detail,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RiwayatStatusCompanion copyWith({
    Value<String>? id,
    Value<String>? bulanId,
    Value<String>? stafId,
    Value<String>? peristiwa,
    Value<int>? revisi,
    Value<String?>? detail,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return RiwayatStatusCompanion(
      id: id ?? this.id,
      bulanId: bulanId ?? this.bulanId,
      stafId: stafId ?? this.stafId,
      peristiwa: peristiwa ?? this.peristiwa,
      revisi: revisi ?? this.revisi,
      detail: detail ?? this.detail,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (bulanId.present) {
      map['bulan_id'] = Variable<String>(bulanId.value);
    }
    if (stafId.present) {
      map['staf_id'] = Variable<String>(stafId.value);
    }
    if (peristiwa.present) {
      map['peristiwa'] = Variable<String>(peristiwa.value);
    }
    if (revisi.present) {
      map['revisi'] = Variable<int>(revisi.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RiwayatStatusCompanion(')
          ..write('id: $id, ')
          ..write('bulanId: $bulanId, ')
          ..write('stafId: $stafId, ')
          ..write('peristiwa: $peristiwa, ')
          ..write('revisi: $revisi, ')
          ..write('detail: $detail, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilsTable profils = $ProfilsTable(this);
  late final $BulansTable bulans = $BulansTable(this);
  late final $EntriTable entri = $EntriTable(this);
  late final $RiwayatStatusTable riwayatStatus = $RiwayatStatusTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profils,
    bulans,
    entri,
    riwayatStatus,
  ];
}

typedef $$ProfilsTableCreateCompanionBuilder = ProfilsCompanion Function({
  required String id,
  Value<String> nama,
  Value<String> jabatan,
  Value<String> namaProgram,
  Value<String> lokasiKerja,
  Value<String> namaPimpinan,
  Value<String?> fotoPath,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$ProfilsTableUpdateCompanionBuilder = ProfilsCompanion Function({
  Value<String> id,
  Value<String> nama,
  Value<String> jabatan,
  Value<String> namaProgram,
  Value<String> lokasiKerja,
  Value<String> namaPimpinan,
  Value<String?> fotoPath,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

class $$ProfilsTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilsTable> {
  $$ProfilsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jabatan => $composableBuilder(
    column: $table.jabatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaProgram => $composableBuilder(
    column: $table.namaProgram,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lokasiKerja => $composableBuilder(
    column: $table.lokasiKerja,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaPimpinan => $composableBuilder(
    column: $table.namaPimpinan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoPath => $composableBuilder(
    column: $table.fotoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilsTable> {
  $$ProfilsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jabatan => $composableBuilder(
    column: $table.jabatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaProgram => $composableBuilder(
    column: $table.namaProgram,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lokasiKerja => $composableBuilder(
    column: $table.lokasiKerja,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaPimpinan => $composableBuilder(
    column: $table.namaPimpinan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoPath => $composableBuilder(
    column: $table.fotoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilsTable> {
  $$ProfilsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get jabatan =>
      $composableBuilder(column: $table.jabatan, builder: (column) => column);

  GeneratedColumn<String> get namaProgram => $composableBuilder(
    column: $table.namaProgram,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lokasiKerja => $composableBuilder(
    column: $table.lokasiKerja,
    builder: (column) => column,
  );

  GeneratedColumn<String> get namaPimpinan => $composableBuilder(
    column: $table.namaPimpinan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fotoPath =>
      $composableBuilder(column: $table.fotoPath, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ProfilsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilsTable,
          Profil,
          $$ProfilsTableFilterComposer,
          $$ProfilsTableOrderingComposer,
          $$ProfilsTableAnnotationComposer,
          $$ProfilsTableCreateCompanionBuilder,
          $$ProfilsTableUpdateCompanionBuilder,
          (Profil, BaseReferences<_$AppDatabase, $ProfilsTable, Profil>),
          Profil,
          PrefetchHooks Function()
        > {
  $$ProfilsTableTableManager(_$AppDatabase db, $ProfilsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> jabatan = const Value.absent(),
                Value<String> namaProgram = const Value.absent(),
                Value<String> lokasiKerja = const Value.absent(),
                Value<String> namaPimpinan = const Value.absent(),
                Value<String?> fotoPath = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilsCompanion(
                id: id,
                nama: nama,
                jabatan: jabatan,
                namaProgram: namaProgram,
                lokasiKerja: lokasiKerja,
                namaPimpinan: namaPimpinan,
                fotoPath: fotoPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> nama = const Value.absent(),
                Value<String> jabatan = const Value.absent(),
                Value<String> namaProgram = const Value.absent(),
                Value<String> lokasiKerja = const Value.absent(),
                Value<String> namaPimpinan = const Value.absent(),
                Value<String?> fotoPath = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProfilsCompanion.insert(
                id: id,
                nama: nama,
                jabatan: jabatan,
                namaProgram: namaProgram,
                lokasiKerja: lokasiKerja,
                namaPimpinan: namaPimpinan,
                fotoPath: fotoPath,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilsTable, Profil>(table),
                  BaseReferences<_$AppDatabase, $ProfilsTable, Profil>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilsTable,
      Profil,
      $$ProfilsTableFilterComposer,
      $$ProfilsTableOrderingComposer,
      $$ProfilsTableAnnotationComposer,
      $$ProfilsTableCreateCompanionBuilder,
      $$ProfilsTableUpdateCompanionBuilder,
      (Profil, BaseReferences<_$AppDatabase, $ProfilsTable, Profil>),
      Profil,
      PrefetchHooks Function()
    >;
typedef $$BulansTableCreateCompanionBuilder = BulansCompanion Function({
  required String id,
  required String stafId,
  required int tahun,
  required int bulan,
  Value<String> status,
  Value<String> catatan,
  Value<int> revisi,
  Value<String?> snapshotNama,
  Value<String?> snapshotJabatan,
  Value<String?> snapshotNamaProgram,
  Value<String?> snapshotLokasiKerja,
  Value<String?> snapshotNamaPimpinan,
  Value<String?> snapshotCatatan,
  Value<int?> lockedAt,
  Value<int?> sentConfirmedAt,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$BulansTableUpdateCompanionBuilder = BulansCompanion Function({
  Value<String> id,
  Value<String> stafId,
  Value<int> tahun,
  Value<int> bulan,
  Value<String> status,
  Value<String> catatan,
  Value<int> revisi,
  Value<String?> snapshotNama,
  Value<String?> snapshotJabatan,
  Value<String?> snapshotNamaProgram,
  Value<String?> snapshotLokasiKerja,
  Value<String?> snapshotNamaPimpinan,
  Value<String?> snapshotCatatan,
  Value<int?> lockedAt,
  Value<int?> sentConfirmedAt,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

class $$BulansTableFilterComposer
    extends Composer<_$AppDatabase, $BulansTable> {
  $$BulansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stafId => $composableBuilder(
    column: $table.stafId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tahun => $composableBuilder(
    column: $table.tahun,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bulan => $composableBuilder(
    column: $table.bulan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revisi => $composableBuilder(
    column: $table.revisi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotNama => $composableBuilder(
    column: $table.snapshotNama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotJabatan => $composableBuilder(
    column: $table.snapshotJabatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotNamaProgram => $composableBuilder(
    column: $table.snapshotNamaProgram,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotLokasiKerja => $composableBuilder(
    column: $table.snapshotLokasiKerja,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotNamaPimpinan => $composableBuilder(
    column: $table.snapshotNamaPimpinan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get snapshotCatatan => $composableBuilder(
    column: $table.snapshotCatatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lockedAt => $composableBuilder(
    column: $table.lockedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sentConfirmedAt => $composableBuilder(
    column: $table.sentConfirmedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BulansTableOrderingComposer
    extends Composer<_$AppDatabase, $BulansTable> {
  $$BulansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stafId => $composableBuilder(
    column: $table.stafId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tahun => $composableBuilder(
    column: $table.tahun,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bulan => $composableBuilder(
    column: $table.bulan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revisi => $composableBuilder(
    column: $table.revisi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotNama => $composableBuilder(
    column: $table.snapshotNama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotJabatan => $composableBuilder(
    column: $table.snapshotJabatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotNamaProgram => $composableBuilder(
    column: $table.snapshotNamaProgram,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotLokasiKerja => $composableBuilder(
    column: $table.snapshotLokasiKerja,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotNamaPimpinan => $composableBuilder(
    column: $table.snapshotNamaPimpinan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotCatatan => $composableBuilder(
    column: $table.snapshotCatatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lockedAt => $composableBuilder(
    column: $table.lockedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sentConfirmedAt => $composableBuilder(
    column: $table.sentConfirmedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BulansTableAnnotationComposer
    extends Composer<_$AppDatabase, $BulansTable> {
  $$BulansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get stafId =>
      $composableBuilder(column: $table.stafId, builder: (column) => column);

  GeneratedColumn<int> get tahun =>
      $composableBuilder(column: $table.tahun, builder: (column) => column);

  GeneratedColumn<int> get bulan =>
      $composableBuilder(column: $table.bulan, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<int> get revisi =>
      $composableBuilder(column: $table.revisi, builder: (column) => column);

  GeneratedColumn<String> get snapshotNama => $composableBuilder(
    column: $table.snapshotNama,
    builder: (column) => column,
  );

  GeneratedColumn<String> get snapshotJabatan => $composableBuilder(
    column: $table.snapshotJabatan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get snapshotNamaProgram => $composableBuilder(
    column: $table.snapshotNamaProgram,
    builder: (column) => column,
  );

  GeneratedColumn<String> get snapshotLokasiKerja => $composableBuilder(
    column: $table.snapshotLokasiKerja,
    builder: (column) => column,
  );

  GeneratedColumn<String> get snapshotNamaPimpinan => $composableBuilder(
    column: $table.snapshotNamaPimpinan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get snapshotCatatan => $composableBuilder(
    column: $table.snapshotCatatan,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lockedAt =>
      $composableBuilder(column: $table.lockedAt, builder: (column) => column);

  GeneratedColumn<int> get sentConfirmedAt => $composableBuilder(
    column: $table.sentConfirmedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$BulansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BulansTable,
          Bulan,
          $$BulansTableFilterComposer,
          $$BulansTableOrderingComposer,
          $$BulansTableAnnotationComposer,
          $$BulansTableCreateCompanionBuilder,
          $$BulansTableUpdateCompanionBuilder,
          (Bulan, BaseReferences<_$AppDatabase, $BulansTable, Bulan>),
          Bulan,
          PrefetchHooks Function()
        > {
  $$BulansTableTableManager(_$AppDatabase db, $BulansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BulansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BulansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BulansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> stafId = const Value.absent(),
                Value<int> tahun = const Value.absent(),
                Value<int> bulan = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> catatan = const Value.absent(),
                Value<int> revisi = const Value.absent(),
                Value<String?> snapshotNama = const Value.absent(),
                Value<String?> snapshotJabatan = const Value.absent(),
                Value<String?> snapshotNamaProgram = const Value.absent(),
                Value<String?> snapshotLokasiKerja = const Value.absent(),
                Value<String?> snapshotNamaPimpinan = const Value.absent(),
                Value<String?> snapshotCatatan = const Value.absent(),
                Value<int?> lockedAt = const Value.absent(),
                Value<int?> sentConfirmedAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BulansCompanion(
                id: id,
                stafId: stafId,
                tahun: tahun,
                bulan: bulan,
                status: status,
                catatan: catatan,
                revisi: revisi,
                snapshotNama: snapshotNama,
                snapshotJabatan: snapshotJabatan,
                snapshotNamaProgram: snapshotNamaProgram,
                snapshotLokasiKerja: snapshotLokasiKerja,
                snapshotNamaPimpinan: snapshotNamaPimpinan,
                snapshotCatatan: snapshotCatatan,
                lockedAt: lockedAt,
                sentConfirmedAt: sentConfirmedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String stafId,
                required int tahun,
                required int bulan,
                Value<String> status = const Value.absent(),
                Value<String> catatan = const Value.absent(),
                Value<int> revisi = const Value.absent(),
                Value<String?> snapshotNama = const Value.absent(),
                Value<String?> snapshotJabatan = const Value.absent(),
                Value<String?> snapshotNamaProgram = const Value.absent(),
                Value<String?> snapshotLokasiKerja = const Value.absent(),
                Value<String?> snapshotNamaPimpinan = const Value.absent(),
                Value<String?> snapshotCatatan = const Value.absent(),
                Value<int?> lockedAt = const Value.absent(),
                Value<int?> sentConfirmedAt = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => BulansCompanion.insert(
                id: id,
                stafId: stafId,
                tahun: tahun,
                bulan: bulan,
                status: status,
                catatan: catatan,
                revisi: revisi,
                snapshotNama: snapshotNama,
                snapshotJabatan: snapshotJabatan,
                snapshotNamaProgram: snapshotNamaProgram,
                snapshotLokasiKerja: snapshotLokasiKerja,
                snapshotNamaPimpinan: snapshotNamaPimpinan,
                snapshotCatatan: snapshotCatatan,
                lockedAt: lockedAt,
                sentConfirmedAt: sentConfirmedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BulansTable, Bulan>(table),
                  BaseReferences<_$AppDatabase, $BulansTable, Bulan>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BulansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BulansTable,
      Bulan,
      $$BulansTableFilterComposer,
      $$BulansTableOrderingComposer,
      $$BulansTableAnnotationComposer,
      $$BulansTableCreateCompanionBuilder,
      $$BulansTableUpdateCompanionBuilder,
      (Bulan, BaseReferences<_$AppDatabase, $BulansTable, Bulan>),
      Bulan,
      PrefetchHooks Function()
    >;
typedef $$EntriTableCreateCompanionBuilder = EntriCompanion Function({
  required String id,
  required String bulanId,
  required String stafId,
  required String jenisEntri,
  required String tanggal,
  required String kategori,
  Value<String?> uraian,
  Value<String?> keterangan,
  Value<String?> lokasi,
  Value<String?> kelompokId,
  Value<int?> mulaiMenit,
  Value<int?> selesaiMenit,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$EntriTableUpdateCompanionBuilder = EntriCompanion Function({
  Value<String> id,
  Value<String> bulanId,
  Value<String> stafId,
  Value<String> jenisEntri,
  Value<String> tanggal,
  Value<String> kategori,
  Value<String?> uraian,
  Value<String?> keterangan,
  Value<String?> lokasi,
  Value<String?> kelompokId,
  Value<int?> mulaiMenit,
  Value<int?> selesaiMenit,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

class $$EntriTableFilterComposer extends Composer<_$AppDatabase, $EntriTable> {
  $$EntriTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bulanId => $composableBuilder(
    column: $table.bulanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stafId => $composableBuilder(
    column: $table.stafId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenisEntri => $composableBuilder(
    column: $table.jenisEntri,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uraian => $composableBuilder(
    column: $table.uraian,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lokasi => $composableBuilder(
    column: $table.lokasi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kelompokId => $composableBuilder(
    column: $table.kelompokId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mulaiMenit => $composableBuilder(
    column: $table.mulaiMenit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selesaiMenit => $composableBuilder(
    column: $table.selesaiMenit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EntriTableOrderingComposer
    extends Composer<_$AppDatabase, $EntriTable> {
  $$EntriTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bulanId => $composableBuilder(
    column: $table.bulanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stafId => $composableBuilder(
    column: $table.stafId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenisEntri => $composableBuilder(
    column: $table.jenisEntri,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uraian => $composableBuilder(
    column: $table.uraian,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lokasi => $composableBuilder(
    column: $table.lokasi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kelompokId => $composableBuilder(
    column: $table.kelompokId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mulaiMenit => $composableBuilder(
    column: $table.mulaiMenit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selesaiMenit => $composableBuilder(
    column: $table.selesaiMenit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EntriTableAnnotationComposer
    extends Composer<_$AppDatabase, $EntriTable> {
  $$EntriTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get bulanId =>
      $composableBuilder(column: $table.bulanId, builder: (column) => column);

  GeneratedColumn<String> get stafId =>
      $composableBuilder(column: $table.stafId, builder: (column) => column);

  GeneratedColumn<String> get jenisEntri => $composableBuilder(
    column: $table.jenisEntri,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<String> get kategori =>
      $composableBuilder(column: $table.kategori, builder: (column) => column);

  GeneratedColumn<String> get uraian =>
      $composableBuilder(column: $table.uraian, builder: (column) => column);

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lokasi =>
      $composableBuilder(column: $table.lokasi, builder: (column) => column);

  GeneratedColumn<String> get kelompokId => $composableBuilder(
    column: $table.kelompokId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mulaiMenit => $composableBuilder(
    column: $table.mulaiMenit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get selesaiMenit => $composableBuilder(
    column: $table.selesaiMenit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$EntriTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EntriTable,
          EntriData,
          $$EntriTableFilterComposer,
          $$EntriTableOrderingComposer,
          $$EntriTableAnnotationComposer,
          $$EntriTableCreateCompanionBuilder,
          $$EntriTableUpdateCompanionBuilder,
          (EntriData, BaseReferences<_$AppDatabase, $EntriTable, EntriData>),
          EntriData,
          PrefetchHooks Function()
        > {
  $$EntriTableTableManager(_$AppDatabase db, $EntriTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EntriTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EntriTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EntriTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> bulanId = const Value.absent(),
                Value<String> stafId = const Value.absent(),
                Value<String> jenisEntri = const Value.absent(),
                Value<String> tanggal = const Value.absent(),
                Value<String> kategori = const Value.absent(),
                Value<String?> uraian = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String?> lokasi = const Value.absent(),
                Value<String?> kelompokId = const Value.absent(),
                Value<int?> mulaiMenit = const Value.absent(),
                Value<int?> selesaiMenit = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EntriCompanion(
                id: id,
                bulanId: bulanId,
                stafId: stafId,
                jenisEntri: jenisEntri,
                tanggal: tanggal,
                kategori: kategori,
                uraian: uraian,
                keterangan: keterangan,
                lokasi: lokasi,
                kelompokId: kelompokId,
                mulaiMenit: mulaiMenit,
                selesaiMenit: selesaiMenit,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String bulanId,
                required String stafId,
                required String jenisEntri,
                required String tanggal,
                required String kategori,
                Value<String?> uraian = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String?> lokasi = const Value.absent(),
                Value<String?> kelompokId = const Value.absent(),
                Value<int?> mulaiMenit = const Value.absent(),
                Value<int?> selesaiMenit = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => EntriCompanion.insert(
                id: id,
                bulanId: bulanId,
                stafId: stafId,
                jenisEntri: jenisEntri,
                tanggal: tanggal,
                kategori: kategori,
                uraian: uraian,
                keterangan: keterangan,
                lokasi: lokasi,
                kelompokId: kelompokId,
                mulaiMenit: mulaiMenit,
                selesaiMenit: selesaiMenit,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EntriTable, EntriData>(table),
                  BaseReferences<_$AppDatabase, $EntriTable, EntriData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EntriTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EntriTable,
      EntriData,
      $$EntriTableFilterComposer,
      $$EntriTableOrderingComposer,
      $$EntriTableAnnotationComposer,
      $$EntriTableCreateCompanionBuilder,
      $$EntriTableUpdateCompanionBuilder,
      (EntriData, BaseReferences<_$AppDatabase, $EntriTable, EntriData>),
      EntriData,
      PrefetchHooks Function()
    >;
typedef $$RiwayatStatusTableCreateCompanionBuilder =
    RiwayatStatusCompanion Function({
      required String id,
      required String bulanId,
      required String stafId,
      required String peristiwa,
      required int revisi,
      Value<String?> detail,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$RiwayatStatusTableUpdateCompanionBuilder =
    RiwayatStatusCompanion Function({
      Value<String> id,
      Value<String> bulanId,
      Value<String> stafId,
      Value<String> peristiwa,
      Value<int> revisi,
      Value<String?> detail,
      Value<int> createdAt,
      Value<int> rowid,
    });

class $$RiwayatStatusTableFilterComposer
    extends Composer<_$AppDatabase, $RiwayatStatusTable> {
  $$RiwayatStatusTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bulanId => $composableBuilder(
    column: $table.bulanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stafId => $composableBuilder(
    column: $table.stafId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peristiwa => $composableBuilder(
    column: $table.peristiwa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revisi => $composableBuilder(
    column: $table.revisi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RiwayatStatusTableOrderingComposer
    extends Composer<_$AppDatabase, $RiwayatStatusTable> {
  $$RiwayatStatusTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bulanId => $composableBuilder(
    column: $table.bulanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stafId => $composableBuilder(
    column: $table.stafId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peristiwa => $composableBuilder(
    column: $table.peristiwa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revisi => $composableBuilder(
    column: $table.revisi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RiwayatStatusTableAnnotationComposer
    extends Composer<_$AppDatabase, $RiwayatStatusTable> {
  $$RiwayatStatusTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get bulanId =>
      $composableBuilder(column: $table.bulanId, builder: (column) => column);

  GeneratedColumn<String> get stafId =>
      $composableBuilder(column: $table.stafId, builder: (column) => column);

  GeneratedColumn<String> get peristiwa =>
      $composableBuilder(column: $table.peristiwa, builder: (column) => column);

  GeneratedColumn<int> get revisi =>
      $composableBuilder(column: $table.revisi, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$RiwayatStatusTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RiwayatStatusTable,
          RiwayatStatusData,
          $$RiwayatStatusTableFilterComposer,
          $$RiwayatStatusTableOrderingComposer,
          $$RiwayatStatusTableAnnotationComposer,
          $$RiwayatStatusTableCreateCompanionBuilder,
          $$RiwayatStatusTableUpdateCompanionBuilder,
          (
            RiwayatStatusData,
            BaseReferences<
              _$AppDatabase,
              $RiwayatStatusTable,
              RiwayatStatusData
            >,
          ),
          RiwayatStatusData,
          PrefetchHooks Function()
        > {
  $$RiwayatStatusTableTableManager(_$AppDatabase db, $RiwayatStatusTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RiwayatStatusTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RiwayatStatusTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RiwayatStatusTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> bulanId = const Value.absent(),
                Value<String> stafId = const Value.absent(),
                Value<String> peristiwa = const Value.absent(),
                Value<int> revisi = const Value.absent(),
                Value<String?> detail = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RiwayatStatusCompanion(
                id: id,
                bulanId: bulanId,
                stafId: stafId,
                peristiwa: peristiwa,
                revisi: revisi,
                detail: detail,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String bulanId,
                required String stafId,
                required String peristiwa,
                required int revisi,
                Value<String?> detail = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => RiwayatStatusCompanion.insert(
                id: id,
                bulanId: bulanId,
                stafId: stafId,
                peristiwa: peristiwa,
                revisi: revisi,
                detail: detail,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RiwayatStatusTable, RiwayatStatusData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RiwayatStatusTable,
                    RiwayatStatusData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RiwayatStatusTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RiwayatStatusTable,
      RiwayatStatusData,
      $$RiwayatStatusTableFilterComposer,
      $$RiwayatStatusTableOrderingComposer,
      $$RiwayatStatusTableAnnotationComposer,
      $$RiwayatStatusTableCreateCompanionBuilder,
      $$RiwayatStatusTableUpdateCompanionBuilder,
      (
        RiwayatStatusData,
        BaseReferences<_$AppDatabase, $RiwayatStatusTable, RiwayatStatusData>,
      ),
      RiwayatStatusData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilsTableTableManager get profils =>
      $$ProfilsTableTableManager(_db, _db.profils);
  $$BulansTableTableManager get bulans =>
      $$BulansTableTableManager(_db, _db.bulans);
  $$EntriTableTableManager get entri =>
      $$EntriTableTableManager(_db, _db.entri);
  $$RiwayatStatusTableTableManager get riwayatStatus =>
      $$RiwayatStatusTableTableManager(_db, _db.riwayatStatus);
}
