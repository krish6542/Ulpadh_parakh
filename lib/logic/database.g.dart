// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ScannedItemsTable extends ScannedItems
    with TableInfo<$ScannedItemsTable, ScannedItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScannedItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cropNameMeta = const VerificationMeta(
    'cropName',
  );
  @override
  late final GeneratedColumn<String> cropName = GeneratedColumn<String>(
    'crop_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _freshnessScoreMeta = const VerificationMeta(
    'freshnessScore',
  );
  @override
  late final GeneratedColumn<int> freshnessScore = GeneratedColumn<int>(
    'freshness_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qualityLabelMeta = const VerificationMeta(
    'qualityLabel',
  );
  @override
  late final GeneratedColumn<String> qualityLabel = GeneratedColumn<String>(
    'quality_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentMarketPriceMeta =
      const VerificationMeta('currentMarketPrice');
  @override
  late final GeneratedColumn<double> currentMarketPrice =
      GeneratedColumn<double>(
        'current_market_price',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _predictedFuturePriceMeta =
      const VerificationMeta('predictedFuturePrice');
  @override
  late final GeneratedColumn<double> predictedFuturePrice =
      GeneratedColumn<double>(
        'predicted_future_price',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _storageCostPerDayMeta = const VerificationMeta(
    'storageCostPerDay',
  );
  @override
  late final GeneratedColumn<double> storageCostPerDay =
      GeneratedColumn<double>(
        'storage_cost_per_day',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _shelfLifeDaysMeta = const VerificationMeta(
    'shelfLifeDays',
  );
  @override
  late final GeneratedColumn<int> shelfLifeDays = GeneratedColumn<int>(
    'shelf_life_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recommendationMeta = const VerificationMeta(
    'recommendation',
  );
  @override
  late final GeneratedColumn<String> recommendation = GeneratedColumn<String>(
    'recommendation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profitGainMeta = const VerificationMeta(
    'profitGain',
  );
  @override
  late final GeneratedColumn<double> profitGain = GeneratedColumn<double>(
    'profit_gain',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scannedAtMeta = const VerificationMeta(
    'scannedAt',
  );
  @override
  late final GeneratedColumn<DateTime> scannedAt = GeneratedColumn<DateTime>(
    'scanned_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cropName,
    freshnessScore,
    qualityLabel,
    currentMarketPrice,
    predictedFuturePrice,
    storageCostPerDay,
    shelfLifeDays,
    recommendation,
    profitGain,
    scannedAt,
    imagePath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scanned_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScannedItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('crop_name')) {
      context.handle(
        _cropNameMeta,
        cropName.isAcceptableOrUnknown(data['crop_name']!, _cropNameMeta),
      );
    } else if (isInserting) {
      context.missing(_cropNameMeta);
    }
    if (data.containsKey('freshness_score')) {
      context.handle(
        _freshnessScoreMeta,
        freshnessScore.isAcceptableOrUnknown(
          data['freshness_score']!,
          _freshnessScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_freshnessScoreMeta);
    }
    if (data.containsKey('quality_label')) {
      context.handle(
        _qualityLabelMeta,
        qualityLabel.isAcceptableOrUnknown(
          data['quality_label']!,
          _qualityLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_qualityLabelMeta);
    }
    if (data.containsKey('current_market_price')) {
      context.handle(
        _currentMarketPriceMeta,
        currentMarketPrice.isAcceptableOrUnknown(
          data['current_market_price']!,
          _currentMarketPriceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentMarketPriceMeta);
    }
    if (data.containsKey('predicted_future_price')) {
      context.handle(
        _predictedFuturePriceMeta,
        predictedFuturePrice.isAcceptableOrUnknown(
          data['predicted_future_price']!,
          _predictedFuturePriceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_predictedFuturePriceMeta);
    }
    if (data.containsKey('storage_cost_per_day')) {
      context.handle(
        _storageCostPerDayMeta,
        storageCostPerDay.isAcceptableOrUnknown(
          data['storage_cost_per_day']!,
          _storageCostPerDayMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_storageCostPerDayMeta);
    }
    if (data.containsKey('shelf_life_days')) {
      context.handle(
        _shelfLifeDaysMeta,
        shelfLifeDays.isAcceptableOrUnknown(
          data['shelf_life_days']!,
          _shelfLifeDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shelfLifeDaysMeta);
    }
    if (data.containsKey('recommendation')) {
      context.handle(
        _recommendationMeta,
        recommendation.isAcceptableOrUnknown(
          data['recommendation']!,
          _recommendationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recommendationMeta);
    }
    if (data.containsKey('profit_gain')) {
      context.handle(
        _profitGainMeta,
        profitGain.isAcceptableOrUnknown(data['profit_gain']!, _profitGainMeta),
      );
    } else if (isInserting) {
      context.missing(_profitGainMeta);
    }
    if (data.containsKey('scanned_at')) {
      context.handle(
        _scannedAtMeta,
        scannedAt.isAcceptableOrUnknown(data['scanned_at']!, _scannedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_scannedAtMeta);
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScannedItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScannedItem(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      cropName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}crop_name'],
          )!,
      freshnessScore:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}freshness_score'],
          )!,
      qualityLabel:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}quality_label'],
          )!,
      currentMarketPrice:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}current_market_price'],
          )!,
      predictedFuturePrice:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}predicted_future_price'],
          )!,
      storageCostPerDay:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}storage_cost_per_day'],
          )!,
      shelfLifeDays:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}shelf_life_days'],
          )!,
      recommendation:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}recommendation'],
          )!,
      profitGain:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}profit_gain'],
          )!,
      scannedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}scanned_at'],
          )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
    );
  }

  @override
  $ScannedItemsTable createAlias(String alias) {
    return $ScannedItemsTable(attachedDatabase, alias);
  }
}

class ScannedItem extends DataClass implements Insertable<ScannedItem> {
  final int id;
  final String cropName;
  final int freshnessScore;
  final String qualityLabel;
  final double currentMarketPrice;
  final double predictedFuturePrice;
  final double storageCostPerDay;
  final int shelfLifeDays;
  final String recommendation;
  final double profitGain;
  final DateTime scannedAt;
  final String? imagePath;
  const ScannedItem({
    required this.id,
    required this.cropName,
    required this.freshnessScore,
    required this.qualityLabel,
    required this.currentMarketPrice,
    required this.predictedFuturePrice,
    required this.storageCostPerDay,
    required this.shelfLifeDays,
    required this.recommendation,
    required this.profitGain,
    required this.scannedAt,
    this.imagePath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['crop_name'] = Variable<String>(cropName);
    map['freshness_score'] = Variable<int>(freshnessScore);
    map['quality_label'] = Variable<String>(qualityLabel);
    map['current_market_price'] = Variable<double>(currentMarketPrice);
    map['predicted_future_price'] = Variable<double>(predictedFuturePrice);
    map['storage_cost_per_day'] = Variable<double>(storageCostPerDay);
    map['shelf_life_days'] = Variable<int>(shelfLifeDays);
    map['recommendation'] = Variable<String>(recommendation);
    map['profit_gain'] = Variable<double>(profitGain);
    map['scanned_at'] = Variable<DateTime>(scannedAt);
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    return map;
  }

  ScannedItemsCompanion toCompanion(bool nullToAbsent) {
    return ScannedItemsCompanion(
      id: Value(id),
      cropName: Value(cropName),
      freshnessScore: Value(freshnessScore),
      qualityLabel: Value(qualityLabel),
      currentMarketPrice: Value(currentMarketPrice),
      predictedFuturePrice: Value(predictedFuturePrice),
      storageCostPerDay: Value(storageCostPerDay),
      shelfLifeDays: Value(shelfLifeDays),
      recommendation: Value(recommendation),
      profitGain: Value(profitGain),
      scannedAt: Value(scannedAt),
      imagePath:
          imagePath == null && nullToAbsent
              ? const Value.absent()
              : Value(imagePath),
    );
  }

  factory ScannedItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScannedItem(
      id: serializer.fromJson<int>(json['id']),
      cropName: serializer.fromJson<String>(json['cropName']),
      freshnessScore: serializer.fromJson<int>(json['freshnessScore']),
      qualityLabel: serializer.fromJson<String>(json['qualityLabel']),
      currentMarketPrice: serializer.fromJson<double>(
        json['currentMarketPrice'],
      ),
      predictedFuturePrice: serializer.fromJson<double>(
        json['predictedFuturePrice'],
      ),
      storageCostPerDay: serializer.fromJson<double>(json['storageCostPerDay']),
      shelfLifeDays: serializer.fromJson<int>(json['shelfLifeDays']),
      recommendation: serializer.fromJson<String>(json['recommendation']),
      profitGain: serializer.fromJson<double>(json['profitGain']),
      scannedAt: serializer.fromJson<DateTime>(json['scannedAt']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cropName': serializer.toJson<String>(cropName),
      'freshnessScore': serializer.toJson<int>(freshnessScore),
      'qualityLabel': serializer.toJson<String>(qualityLabel),
      'currentMarketPrice': serializer.toJson<double>(currentMarketPrice),
      'predictedFuturePrice': serializer.toJson<double>(predictedFuturePrice),
      'storageCostPerDay': serializer.toJson<double>(storageCostPerDay),
      'shelfLifeDays': serializer.toJson<int>(shelfLifeDays),
      'recommendation': serializer.toJson<String>(recommendation),
      'profitGain': serializer.toJson<double>(profitGain),
      'scannedAt': serializer.toJson<DateTime>(scannedAt),
      'imagePath': serializer.toJson<String?>(imagePath),
    };
  }

  ScannedItem copyWith({
    int? id,
    String? cropName,
    int? freshnessScore,
    String? qualityLabel,
    double? currentMarketPrice,
    double? predictedFuturePrice,
    double? storageCostPerDay,
    int? shelfLifeDays,
    String? recommendation,
    double? profitGain,
    DateTime? scannedAt,
    Value<String?> imagePath = const Value.absent(),
  }) => ScannedItem(
    id: id ?? this.id,
    cropName: cropName ?? this.cropName,
    freshnessScore: freshnessScore ?? this.freshnessScore,
    qualityLabel: qualityLabel ?? this.qualityLabel,
    currentMarketPrice: currentMarketPrice ?? this.currentMarketPrice,
    predictedFuturePrice: predictedFuturePrice ?? this.predictedFuturePrice,
    storageCostPerDay: storageCostPerDay ?? this.storageCostPerDay,
    shelfLifeDays: shelfLifeDays ?? this.shelfLifeDays,
    recommendation: recommendation ?? this.recommendation,
    profitGain: profitGain ?? this.profitGain,
    scannedAt: scannedAt ?? this.scannedAt,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
  );
  ScannedItem copyWithCompanion(ScannedItemsCompanion data) {
    return ScannedItem(
      id: data.id.present ? data.id.value : this.id,
      cropName: data.cropName.present ? data.cropName.value : this.cropName,
      freshnessScore:
          data.freshnessScore.present
              ? data.freshnessScore.value
              : this.freshnessScore,
      qualityLabel:
          data.qualityLabel.present
              ? data.qualityLabel.value
              : this.qualityLabel,
      currentMarketPrice:
          data.currentMarketPrice.present
              ? data.currentMarketPrice.value
              : this.currentMarketPrice,
      predictedFuturePrice:
          data.predictedFuturePrice.present
              ? data.predictedFuturePrice.value
              : this.predictedFuturePrice,
      storageCostPerDay:
          data.storageCostPerDay.present
              ? data.storageCostPerDay.value
              : this.storageCostPerDay,
      shelfLifeDays:
          data.shelfLifeDays.present
              ? data.shelfLifeDays.value
              : this.shelfLifeDays,
      recommendation:
          data.recommendation.present
              ? data.recommendation.value
              : this.recommendation,
      profitGain:
          data.profitGain.present ? data.profitGain.value : this.profitGain,
      scannedAt: data.scannedAt.present ? data.scannedAt.value : this.scannedAt,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScannedItem(')
          ..write('id: $id, ')
          ..write('cropName: $cropName, ')
          ..write('freshnessScore: $freshnessScore, ')
          ..write('qualityLabel: $qualityLabel, ')
          ..write('currentMarketPrice: $currentMarketPrice, ')
          ..write('predictedFuturePrice: $predictedFuturePrice, ')
          ..write('storageCostPerDay: $storageCostPerDay, ')
          ..write('shelfLifeDays: $shelfLifeDays, ')
          ..write('recommendation: $recommendation, ')
          ..write('profitGain: $profitGain, ')
          ..write('scannedAt: $scannedAt, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cropName,
    freshnessScore,
    qualityLabel,
    currentMarketPrice,
    predictedFuturePrice,
    storageCostPerDay,
    shelfLifeDays,
    recommendation,
    profitGain,
    scannedAt,
    imagePath,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScannedItem &&
          other.id == this.id &&
          other.cropName == this.cropName &&
          other.freshnessScore == this.freshnessScore &&
          other.qualityLabel == this.qualityLabel &&
          other.currentMarketPrice == this.currentMarketPrice &&
          other.predictedFuturePrice == this.predictedFuturePrice &&
          other.storageCostPerDay == this.storageCostPerDay &&
          other.shelfLifeDays == this.shelfLifeDays &&
          other.recommendation == this.recommendation &&
          other.profitGain == this.profitGain &&
          other.scannedAt == this.scannedAt &&
          other.imagePath == this.imagePath);
}

class ScannedItemsCompanion extends UpdateCompanion<ScannedItem> {
  final Value<int> id;
  final Value<String> cropName;
  final Value<int> freshnessScore;
  final Value<String> qualityLabel;
  final Value<double> currentMarketPrice;
  final Value<double> predictedFuturePrice;
  final Value<double> storageCostPerDay;
  final Value<int> shelfLifeDays;
  final Value<String> recommendation;
  final Value<double> profitGain;
  final Value<DateTime> scannedAt;
  final Value<String?> imagePath;
  const ScannedItemsCompanion({
    this.id = const Value.absent(),
    this.cropName = const Value.absent(),
    this.freshnessScore = const Value.absent(),
    this.qualityLabel = const Value.absent(),
    this.currentMarketPrice = const Value.absent(),
    this.predictedFuturePrice = const Value.absent(),
    this.storageCostPerDay = const Value.absent(),
    this.shelfLifeDays = const Value.absent(),
    this.recommendation = const Value.absent(),
    this.profitGain = const Value.absent(),
    this.scannedAt = const Value.absent(),
    this.imagePath = const Value.absent(),
  });
  ScannedItemsCompanion.insert({
    this.id = const Value.absent(),
    required String cropName,
    required int freshnessScore,
    required String qualityLabel,
    required double currentMarketPrice,
    required double predictedFuturePrice,
    required double storageCostPerDay,
    required int shelfLifeDays,
    required String recommendation,
    required double profitGain,
    required DateTime scannedAt,
    this.imagePath = const Value.absent(),
  }) : cropName = Value(cropName),
       freshnessScore = Value(freshnessScore),
       qualityLabel = Value(qualityLabel),
       currentMarketPrice = Value(currentMarketPrice),
       predictedFuturePrice = Value(predictedFuturePrice),
       storageCostPerDay = Value(storageCostPerDay),
       shelfLifeDays = Value(shelfLifeDays),
       recommendation = Value(recommendation),
       profitGain = Value(profitGain),
       scannedAt = Value(scannedAt);
  static Insertable<ScannedItem> custom({
    Expression<int>? id,
    Expression<String>? cropName,
    Expression<int>? freshnessScore,
    Expression<String>? qualityLabel,
    Expression<double>? currentMarketPrice,
    Expression<double>? predictedFuturePrice,
    Expression<double>? storageCostPerDay,
    Expression<int>? shelfLifeDays,
    Expression<String>? recommendation,
    Expression<double>? profitGain,
    Expression<DateTime>? scannedAt,
    Expression<String>? imagePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cropName != null) 'crop_name': cropName,
      if (freshnessScore != null) 'freshness_score': freshnessScore,
      if (qualityLabel != null) 'quality_label': qualityLabel,
      if (currentMarketPrice != null)
        'current_market_price': currentMarketPrice,
      if (predictedFuturePrice != null)
        'predicted_future_price': predictedFuturePrice,
      if (storageCostPerDay != null) 'storage_cost_per_day': storageCostPerDay,
      if (shelfLifeDays != null) 'shelf_life_days': shelfLifeDays,
      if (recommendation != null) 'recommendation': recommendation,
      if (profitGain != null) 'profit_gain': profitGain,
      if (scannedAt != null) 'scanned_at': scannedAt,
      if (imagePath != null) 'image_path': imagePath,
    });
  }

  ScannedItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? cropName,
    Value<int>? freshnessScore,
    Value<String>? qualityLabel,
    Value<double>? currentMarketPrice,
    Value<double>? predictedFuturePrice,
    Value<double>? storageCostPerDay,
    Value<int>? shelfLifeDays,
    Value<String>? recommendation,
    Value<double>? profitGain,
    Value<DateTime>? scannedAt,
    Value<String?>? imagePath,
  }) {
    return ScannedItemsCompanion(
      id: id ?? this.id,
      cropName: cropName ?? this.cropName,
      freshnessScore: freshnessScore ?? this.freshnessScore,
      qualityLabel: qualityLabel ?? this.qualityLabel,
      currentMarketPrice: currentMarketPrice ?? this.currentMarketPrice,
      predictedFuturePrice: predictedFuturePrice ?? this.predictedFuturePrice,
      storageCostPerDay: storageCostPerDay ?? this.storageCostPerDay,
      shelfLifeDays: shelfLifeDays ?? this.shelfLifeDays,
      recommendation: recommendation ?? this.recommendation,
      profitGain: profitGain ?? this.profitGain,
      scannedAt: scannedAt ?? this.scannedAt,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cropName.present) {
      map['crop_name'] = Variable<String>(cropName.value);
    }
    if (freshnessScore.present) {
      map['freshness_score'] = Variable<int>(freshnessScore.value);
    }
    if (qualityLabel.present) {
      map['quality_label'] = Variable<String>(qualityLabel.value);
    }
    if (currentMarketPrice.present) {
      map['current_market_price'] = Variable<double>(currentMarketPrice.value);
    }
    if (predictedFuturePrice.present) {
      map['predicted_future_price'] = Variable<double>(
        predictedFuturePrice.value,
      );
    }
    if (storageCostPerDay.present) {
      map['storage_cost_per_day'] = Variable<double>(storageCostPerDay.value);
    }
    if (shelfLifeDays.present) {
      map['shelf_life_days'] = Variable<int>(shelfLifeDays.value);
    }
    if (recommendation.present) {
      map['recommendation'] = Variable<String>(recommendation.value);
    }
    if (profitGain.present) {
      map['profit_gain'] = Variable<double>(profitGain.value);
    }
    if (scannedAt.present) {
      map['scanned_at'] = Variable<DateTime>(scannedAt.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScannedItemsCompanion(')
          ..write('id: $id, ')
          ..write('cropName: $cropName, ')
          ..write('freshnessScore: $freshnessScore, ')
          ..write('qualityLabel: $qualityLabel, ')
          ..write('currentMarketPrice: $currentMarketPrice, ')
          ..write('predictedFuturePrice: $predictedFuturePrice, ')
          ..write('storageCostPerDay: $storageCostPerDay, ')
          ..write('shelfLifeDays: $shelfLifeDays, ')
          ..write('recommendation: $recommendation, ')
          ..write('profitGain: $profitGain, ')
          ..write('scannedAt: $scannedAt, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }
}

class $CachedPricesTable extends CachedPrices
    with TableInfo<$CachedPricesTable, CachedPrice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedPricesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cropNameMeta = const VerificationMeta(
    'cropName',
  );
  @override
  late final GeneratedColumn<String> cropName = GeneratedColumn<String>(
    'crop_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _districtMeta = const VerificationMeta(
    'district',
  );
  @override
  late final GeneratedColumn<String> district = GeneratedColumn<String>(
    'district',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minPriceMeta = const VerificationMeta(
    'minPrice',
  );
  @override
  late final GeneratedColumn<double> minPrice = GeneratedColumn<double>(
    'min_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxPriceMeta = const VerificationMeta(
    'maxPrice',
  );
  @override
  late final GeneratedColumn<double> maxPrice = GeneratedColumn<double>(
    'max_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modalPriceMeta = const VerificationMeta(
    'modalPrice',
  );
  @override
  late final GeneratedColumn<double> modalPrice = GeneratedColumn<double>(
    'modal_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fetchedAtMeta = const VerificationMeta(
    'fetchedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fetchedAt = GeneratedColumn<DateTime>(
    'fetched_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isStaleMeta = const VerificationMeta(
    'isStale',
  );
  @override
  late final GeneratedColumn<bool> isStale = GeneratedColumn<bool>(
    'is_stale',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_stale" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cropName,
    district,
    minPrice,
    maxPrice,
    modalPrice,
    fetchedAt,
    isStale,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_prices';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedPrice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('crop_name')) {
      context.handle(
        _cropNameMeta,
        cropName.isAcceptableOrUnknown(data['crop_name']!, _cropNameMeta),
      );
    } else if (isInserting) {
      context.missing(_cropNameMeta);
    }
    if (data.containsKey('district')) {
      context.handle(
        _districtMeta,
        district.isAcceptableOrUnknown(data['district']!, _districtMeta),
      );
    } else if (isInserting) {
      context.missing(_districtMeta);
    }
    if (data.containsKey('min_price')) {
      context.handle(
        _minPriceMeta,
        minPrice.isAcceptableOrUnknown(data['min_price']!, _minPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_minPriceMeta);
    }
    if (data.containsKey('max_price')) {
      context.handle(
        _maxPriceMeta,
        maxPrice.isAcceptableOrUnknown(data['max_price']!, _maxPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_maxPriceMeta);
    }
    if (data.containsKey('modal_price')) {
      context.handle(
        _modalPriceMeta,
        modalPrice.isAcceptableOrUnknown(data['modal_price']!, _modalPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_modalPriceMeta);
    }
    if (data.containsKey('fetched_at')) {
      context.handle(
        _fetchedAtMeta,
        fetchedAt.isAcceptableOrUnknown(data['fetched_at']!, _fetchedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_fetchedAtMeta);
    }
    if (data.containsKey('is_stale')) {
      context.handle(
        _isStaleMeta,
        isStale.isAcceptableOrUnknown(data['is_stale']!, _isStaleMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedPrice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedPrice(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      cropName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}crop_name'],
          )!,
      district:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}district'],
          )!,
      minPrice:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}min_price'],
          )!,
      maxPrice:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}max_price'],
          )!,
      modalPrice:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}modal_price'],
          )!,
      fetchedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}fetched_at'],
          )!,
      isStale:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_stale'],
          )!,
    );
  }

  @override
  $CachedPricesTable createAlias(String alias) {
    return $CachedPricesTable(attachedDatabase, alias);
  }
}

class CachedPrice extends DataClass implements Insertable<CachedPrice> {
  final int id;
  final String cropName;
  final String district;
  final double minPrice;
  final double maxPrice;
  final double modalPrice;
  final DateTime fetchedAt;
  final bool isStale;
  const CachedPrice({
    required this.id,
    required this.cropName,
    required this.district,
    required this.minPrice,
    required this.maxPrice,
    required this.modalPrice,
    required this.fetchedAt,
    required this.isStale,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['crop_name'] = Variable<String>(cropName);
    map['district'] = Variable<String>(district);
    map['min_price'] = Variable<double>(minPrice);
    map['max_price'] = Variable<double>(maxPrice);
    map['modal_price'] = Variable<double>(modalPrice);
    map['fetched_at'] = Variable<DateTime>(fetchedAt);
    map['is_stale'] = Variable<bool>(isStale);
    return map;
  }

  CachedPricesCompanion toCompanion(bool nullToAbsent) {
    return CachedPricesCompanion(
      id: Value(id),
      cropName: Value(cropName),
      district: Value(district),
      minPrice: Value(minPrice),
      maxPrice: Value(maxPrice),
      modalPrice: Value(modalPrice),
      fetchedAt: Value(fetchedAt),
      isStale: Value(isStale),
    );
  }

  factory CachedPrice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedPrice(
      id: serializer.fromJson<int>(json['id']),
      cropName: serializer.fromJson<String>(json['cropName']),
      district: serializer.fromJson<String>(json['district']),
      minPrice: serializer.fromJson<double>(json['minPrice']),
      maxPrice: serializer.fromJson<double>(json['maxPrice']),
      modalPrice: serializer.fromJson<double>(json['modalPrice']),
      fetchedAt: serializer.fromJson<DateTime>(json['fetchedAt']),
      isStale: serializer.fromJson<bool>(json['isStale']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cropName': serializer.toJson<String>(cropName),
      'district': serializer.toJson<String>(district),
      'minPrice': serializer.toJson<double>(minPrice),
      'maxPrice': serializer.toJson<double>(maxPrice),
      'modalPrice': serializer.toJson<double>(modalPrice),
      'fetchedAt': serializer.toJson<DateTime>(fetchedAt),
      'isStale': serializer.toJson<bool>(isStale),
    };
  }

  CachedPrice copyWith({
    int? id,
    String? cropName,
    String? district,
    double? minPrice,
    double? maxPrice,
    double? modalPrice,
    DateTime? fetchedAt,
    bool? isStale,
  }) => CachedPrice(
    id: id ?? this.id,
    cropName: cropName ?? this.cropName,
    district: district ?? this.district,
    minPrice: minPrice ?? this.minPrice,
    maxPrice: maxPrice ?? this.maxPrice,
    modalPrice: modalPrice ?? this.modalPrice,
    fetchedAt: fetchedAt ?? this.fetchedAt,
    isStale: isStale ?? this.isStale,
  );
  CachedPrice copyWithCompanion(CachedPricesCompanion data) {
    return CachedPrice(
      id: data.id.present ? data.id.value : this.id,
      cropName: data.cropName.present ? data.cropName.value : this.cropName,
      district: data.district.present ? data.district.value : this.district,
      minPrice: data.minPrice.present ? data.minPrice.value : this.minPrice,
      maxPrice: data.maxPrice.present ? data.maxPrice.value : this.maxPrice,
      modalPrice:
          data.modalPrice.present ? data.modalPrice.value : this.modalPrice,
      fetchedAt: data.fetchedAt.present ? data.fetchedAt.value : this.fetchedAt,
      isStale: data.isStale.present ? data.isStale.value : this.isStale,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedPrice(')
          ..write('id: $id, ')
          ..write('cropName: $cropName, ')
          ..write('district: $district, ')
          ..write('minPrice: $minPrice, ')
          ..write('maxPrice: $maxPrice, ')
          ..write('modalPrice: $modalPrice, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('isStale: $isStale')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cropName,
    district,
    minPrice,
    maxPrice,
    modalPrice,
    fetchedAt,
    isStale,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedPrice &&
          other.id == this.id &&
          other.cropName == this.cropName &&
          other.district == this.district &&
          other.minPrice == this.minPrice &&
          other.maxPrice == this.maxPrice &&
          other.modalPrice == this.modalPrice &&
          other.fetchedAt == this.fetchedAt &&
          other.isStale == this.isStale);
}

class CachedPricesCompanion extends UpdateCompanion<CachedPrice> {
  final Value<int> id;
  final Value<String> cropName;
  final Value<String> district;
  final Value<double> minPrice;
  final Value<double> maxPrice;
  final Value<double> modalPrice;
  final Value<DateTime> fetchedAt;
  final Value<bool> isStale;
  const CachedPricesCompanion({
    this.id = const Value.absent(),
    this.cropName = const Value.absent(),
    this.district = const Value.absent(),
    this.minPrice = const Value.absent(),
    this.maxPrice = const Value.absent(),
    this.modalPrice = const Value.absent(),
    this.fetchedAt = const Value.absent(),
    this.isStale = const Value.absent(),
  });
  CachedPricesCompanion.insert({
    this.id = const Value.absent(),
    required String cropName,
    required String district,
    required double minPrice,
    required double maxPrice,
    required double modalPrice,
    required DateTime fetchedAt,
    this.isStale = const Value.absent(),
  }) : cropName = Value(cropName),
       district = Value(district),
       minPrice = Value(minPrice),
       maxPrice = Value(maxPrice),
       modalPrice = Value(modalPrice),
       fetchedAt = Value(fetchedAt);
  static Insertable<CachedPrice> custom({
    Expression<int>? id,
    Expression<String>? cropName,
    Expression<String>? district,
    Expression<double>? minPrice,
    Expression<double>? maxPrice,
    Expression<double>? modalPrice,
    Expression<DateTime>? fetchedAt,
    Expression<bool>? isStale,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cropName != null) 'crop_name': cropName,
      if (district != null) 'district': district,
      if (minPrice != null) 'min_price': minPrice,
      if (maxPrice != null) 'max_price': maxPrice,
      if (modalPrice != null) 'modal_price': modalPrice,
      if (fetchedAt != null) 'fetched_at': fetchedAt,
      if (isStale != null) 'is_stale': isStale,
    });
  }

  CachedPricesCompanion copyWith({
    Value<int>? id,
    Value<String>? cropName,
    Value<String>? district,
    Value<double>? minPrice,
    Value<double>? maxPrice,
    Value<double>? modalPrice,
    Value<DateTime>? fetchedAt,
    Value<bool>? isStale,
  }) {
    return CachedPricesCompanion(
      id: id ?? this.id,
      cropName: cropName ?? this.cropName,
      district: district ?? this.district,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      modalPrice: modalPrice ?? this.modalPrice,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      isStale: isStale ?? this.isStale,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cropName.present) {
      map['crop_name'] = Variable<String>(cropName.value);
    }
    if (district.present) {
      map['district'] = Variable<String>(district.value);
    }
    if (minPrice.present) {
      map['min_price'] = Variable<double>(minPrice.value);
    }
    if (maxPrice.present) {
      map['max_price'] = Variable<double>(maxPrice.value);
    }
    if (modalPrice.present) {
      map['modal_price'] = Variable<double>(modalPrice.value);
    }
    if (fetchedAt.present) {
      map['fetched_at'] = Variable<DateTime>(fetchedAt.value);
    }
    if (isStale.present) {
      map['is_stale'] = Variable<bool>(isStale.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedPricesCompanion(')
          ..write('id: $id, ')
          ..write('cropName: $cropName, ')
          ..write('district: $district, ')
          ..write('minPrice: $minPrice, ')
          ..write('maxPrice: $maxPrice, ')
          ..write('modalPrice: $modalPrice, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('isStale: $isStale')
          ..write(')'))
        .toString();
  }
}

class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _districtMeta = const VerificationMeta(
    'district',
  );
  @override
  late final GeneratedColumn<String> district = GeneratedColumn<String>(
    'district',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pinMeta = const VerificationMeta('pin');
  @override
  late final GeneratedColumn<String> pin = GeneratedColumn<String>(
    'pin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('B'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    phone,
    role,
    district,
    pin,
    category,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('district')) {
      context.handle(
        _districtMeta,
        district.isAcceptableOrUnknown(data['district']!, _districtMeta),
      );
    } else if (isInserting) {
      context.missing(_districtMeta);
    }
    if (data.containsKey('pin')) {
      context.handle(
        _pinMeta,
        pin.isAcceptableOrUnknown(data['pin']!, _pinMeta),
      );
    } else if (isInserting) {
      context.missing(_pinMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      phone:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}phone'],
          )!,
      role:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}role'],
          )!,
      district:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}district'],
          )!,
      pin:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}pin'],
          )!,
      category:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}category'],
          )!,
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final int id;
  final String name;
  final String phone;
  final String role;
  final String district;
  final String pin;
  final String category;
  const User({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    required this.district,
    required this.pin,
    required this.category,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['phone'] = Variable<String>(phone);
    map['role'] = Variable<String>(role);
    map['district'] = Variable<String>(district);
    map['pin'] = Variable<String>(pin);
    map['category'] = Variable<String>(category);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      name: Value(name),
      phone: Value(phone),
      role: Value(role),
      district: Value(district),
      pin: Value(pin),
      category: Value(category),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String>(json['phone']),
      role: serializer.fromJson<String>(json['role']),
      district: serializer.fromJson<String>(json['district']),
      pin: serializer.fromJson<String>(json['pin']),
      category: serializer.fromJson<String>(json['category']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String>(phone),
      'role': serializer.toJson<String>(role),
      'district': serializer.toJson<String>(district),
      'pin': serializer.toJson<String>(pin),
      'category': serializer.toJson<String>(category),
    };
  }

  User copyWith({
    int? id,
    String? name,
    String? phone,
    String? role,
    String? district,
    String? pin,
    String? category,
  }) => User(
    id: id ?? this.id,
    name: name ?? this.name,
    phone: phone ?? this.phone,
    role: role ?? this.role,
    district: district ?? this.district,
    pin: pin ?? this.pin,
    category: category ?? this.category,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      role: data.role.present ? data.role.value : this.role,
      district: data.district.present ? data.district.value : this.district,
      pin: data.pin.present ? data.pin.value : this.pin,
      category: data.category.present ? data.category.value : this.category,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('role: $role, ')
          ..write('district: $district, ')
          ..write('pin: $pin, ')
          ..write('category: $category')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, phone, role, district, pin, category);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.role == this.role &&
          other.district == this.district &&
          other.pin == this.pin &&
          other.category == this.category);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> phone;
  final Value<String> role;
  final Value<String> district;
  final Value<String> pin;
  final Value<String> category;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.role = const Value.absent(),
    this.district = const Value.absent(),
    this.pin = const Value.absent(),
    this.category = const Value.absent(),
  });
  UsersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String phone,
    required String role,
    required String district,
    required String pin,
    this.category = const Value.absent(),
  }) : name = Value(name),
       phone = Value(phone),
       role = Value(role),
       district = Value(district),
       pin = Value(pin);
  static Insertable<User> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? role,
    Expression<String>? district,
    Expression<String>? pin,
    Expression<String>? category,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (role != null) 'role': role,
      if (district != null) 'district': district,
      if (pin != null) 'pin': pin,
      if (category != null) 'category': category,
    });
  }

  UsersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? phone,
    Value<String>? role,
    Value<String>? district,
    Value<String>? pin,
    Value<String>? category,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      district: district ?? this.district,
      pin: pin ?? this.pin,
      category: category ?? this.category,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (district.present) {
      map['district'] = Variable<String>(district.value);
    }
    if (pin.present) {
      map['pin'] = Variable<String>(pin.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('role: $role, ')
          ..write('district: $district, ')
          ..write('pin: $pin, ')
          ..write('category: $category')
          ..write(')'))
        .toString();
  }
}

class $DealerInventoryTable extends DealerInventory
    with TableInfo<$DealerInventoryTable, DealerItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DealerInventoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dealerIdMeta = const VerificationMeta(
    'dealerId',
  );
  @override
  late final GeneratedColumn<int> dealerId = GeneratedColumn<int>(
    'dealer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _cropNameMeta = const VerificationMeta(
    'cropName',
  );
  @override
  late final GeneratedColumn<String> cropName = GeneratedColumn<String>(
    'crop_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityKgMeta = const VerificationMeta(
    'quantityKg',
  );
  @override
  late final GeneratedColumn<double> quantityKg = GeneratedColumn<double>(
    'quantity_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _capacityKgMeta = const VerificationMeta(
    'capacityKg',
  );
  @override
  late final GeneratedColumn<double> capacityKg = GeneratedColumn<double>(
    'capacity_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1000.0),
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Warehouse'),
  );
  static const VerificationMeta _lastUpdatedMeta = const VerificationMeta(
    'lastUpdated',
  );
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
    'last_updated',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dealerId,
    cropName,
    quantityKg,
    capacityKg,
    location,
    lastUpdated,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dealer_inventory';
  @override
  VerificationContext validateIntegrity(
    Insertable<DealerItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dealer_id')) {
      context.handle(
        _dealerIdMeta,
        dealerId.isAcceptableOrUnknown(data['dealer_id']!, _dealerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_dealerIdMeta);
    }
    if (data.containsKey('crop_name')) {
      context.handle(
        _cropNameMeta,
        cropName.isAcceptableOrUnknown(data['crop_name']!, _cropNameMeta),
      );
    } else if (isInserting) {
      context.missing(_cropNameMeta);
    }
    if (data.containsKey('quantity_kg')) {
      context.handle(
        _quantityKgMeta,
        quantityKg.isAcceptableOrUnknown(data['quantity_kg']!, _quantityKgMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityKgMeta);
    }
    if (data.containsKey('capacity_kg')) {
      context.handle(
        _capacityKgMeta,
        capacityKg.isAcceptableOrUnknown(data['capacity_kg']!, _capacityKgMeta),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('last_updated')) {
      context.handle(
        _lastUpdatedMeta,
        lastUpdated.isAcceptableOrUnknown(
          data['last_updated']!,
          _lastUpdatedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DealerItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DealerItem(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      dealerId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}dealer_id'],
          )!,
      cropName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}crop_name'],
          )!,
      quantityKg:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}quantity_kg'],
          )!,
      capacityKg:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}capacity_kg'],
          )!,
      location:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}location'],
          )!,
      lastUpdated:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}last_updated'],
          )!,
    );
  }

  @override
  $DealerInventoryTable createAlias(String alias) {
    return $DealerInventoryTable(attachedDatabase, alias);
  }
}

class DealerItem extends DataClass implements Insertable<DealerItem> {
  final int id;
  final int dealerId;
  final String cropName;
  final double quantityKg;
  final double capacityKg;
  final String location;
  final DateTime lastUpdated;
  const DealerItem({
    required this.id,
    required this.dealerId,
    required this.cropName,
    required this.quantityKg,
    required this.capacityKg,
    required this.location,
    required this.lastUpdated,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['dealer_id'] = Variable<int>(dealerId);
    map['crop_name'] = Variable<String>(cropName);
    map['quantity_kg'] = Variable<double>(quantityKg);
    map['capacity_kg'] = Variable<double>(capacityKg);
    map['location'] = Variable<String>(location);
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    return map;
  }

  DealerInventoryCompanion toCompanion(bool nullToAbsent) {
    return DealerInventoryCompanion(
      id: Value(id),
      dealerId: Value(dealerId),
      cropName: Value(cropName),
      quantityKg: Value(quantityKg),
      capacityKg: Value(capacityKg),
      location: Value(location),
      lastUpdated: Value(lastUpdated),
    );
  }

  factory DealerItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DealerItem(
      id: serializer.fromJson<int>(json['id']),
      dealerId: serializer.fromJson<int>(json['dealerId']),
      cropName: serializer.fromJson<String>(json['cropName']),
      quantityKg: serializer.fromJson<double>(json['quantityKg']),
      capacityKg: serializer.fromJson<double>(json['capacityKg']),
      location: serializer.fromJson<String>(json['location']),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dealerId': serializer.toJson<int>(dealerId),
      'cropName': serializer.toJson<String>(cropName),
      'quantityKg': serializer.toJson<double>(quantityKg),
      'capacityKg': serializer.toJson<double>(capacityKg),
      'location': serializer.toJson<String>(location),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
    };
  }

  DealerItem copyWith({
    int? id,
    int? dealerId,
    String? cropName,
    double? quantityKg,
    double? capacityKg,
    String? location,
    DateTime? lastUpdated,
  }) => DealerItem(
    id: id ?? this.id,
    dealerId: dealerId ?? this.dealerId,
    cropName: cropName ?? this.cropName,
    quantityKg: quantityKg ?? this.quantityKg,
    capacityKg: capacityKg ?? this.capacityKg,
    location: location ?? this.location,
    lastUpdated: lastUpdated ?? this.lastUpdated,
  );
  DealerItem copyWithCompanion(DealerInventoryCompanion data) {
    return DealerItem(
      id: data.id.present ? data.id.value : this.id,
      dealerId: data.dealerId.present ? data.dealerId.value : this.dealerId,
      cropName: data.cropName.present ? data.cropName.value : this.cropName,
      quantityKg:
          data.quantityKg.present ? data.quantityKg.value : this.quantityKg,
      capacityKg:
          data.capacityKg.present ? data.capacityKg.value : this.capacityKg,
      location: data.location.present ? data.location.value : this.location,
      lastUpdated:
          data.lastUpdated.present ? data.lastUpdated.value : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DealerItem(')
          ..write('id: $id, ')
          ..write('dealerId: $dealerId, ')
          ..write('cropName: $cropName, ')
          ..write('quantityKg: $quantityKg, ')
          ..write('capacityKg: $capacityKg, ')
          ..write('location: $location, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dealerId,
    cropName,
    quantityKg,
    capacityKg,
    location,
    lastUpdated,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DealerItem &&
          other.id == this.id &&
          other.dealerId == this.dealerId &&
          other.cropName == this.cropName &&
          other.quantityKg == this.quantityKg &&
          other.capacityKg == this.capacityKg &&
          other.location == this.location &&
          other.lastUpdated == this.lastUpdated);
}

class DealerInventoryCompanion extends UpdateCompanion<DealerItem> {
  final Value<int> id;
  final Value<int> dealerId;
  final Value<String> cropName;
  final Value<double> quantityKg;
  final Value<double> capacityKg;
  final Value<String> location;
  final Value<DateTime> lastUpdated;
  const DealerInventoryCompanion({
    this.id = const Value.absent(),
    this.dealerId = const Value.absent(),
    this.cropName = const Value.absent(),
    this.quantityKg = const Value.absent(),
    this.capacityKg = const Value.absent(),
    this.location = const Value.absent(),
    this.lastUpdated = const Value.absent(),
  });
  DealerInventoryCompanion.insert({
    this.id = const Value.absent(),
    required int dealerId,
    required String cropName,
    required double quantityKg,
    this.capacityKg = const Value.absent(),
    this.location = const Value.absent(),
    required DateTime lastUpdated,
  }) : dealerId = Value(dealerId),
       cropName = Value(cropName),
       quantityKg = Value(quantityKg),
       lastUpdated = Value(lastUpdated);
  static Insertable<DealerItem> custom({
    Expression<int>? id,
    Expression<int>? dealerId,
    Expression<String>? cropName,
    Expression<double>? quantityKg,
    Expression<double>? capacityKg,
    Expression<String>? location,
    Expression<DateTime>? lastUpdated,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dealerId != null) 'dealer_id': dealerId,
      if (cropName != null) 'crop_name': cropName,
      if (quantityKg != null) 'quantity_kg': quantityKg,
      if (capacityKg != null) 'capacity_kg': capacityKg,
      if (location != null) 'location': location,
      if (lastUpdated != null) 'last_updated': lastUpdated,
    });
  }

  DealerInventoryCompanion copyWith({
    Value<int>? id,
    Value<int>? dealerId,
    Value<String>? cropName,
    Value<double>? quantityKg,
    Value<double>? capacityKg,
    Value<String>? location,
    Value<DateTime>? lastUpdated,
  }) {
    return DealerInventoryCompanion(
      id: id ?? this.id,
      dealerId: dealerId ?? this.dealerId,
      cropName: cropName ?? this.cropName,
      quantityKg: quantityKg ?? this.quantityKg,
      capacityKg: capacityKg ?? this.capacityKg,
      location: location ?? this.location,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dealerId.present) {
      map['dealer_id'] = Variable<int>(dealerId.value);
    }
    if (cropName.present) {
      map['crop_name'] = Variable<String>(cropName.value);
    }
    if (quantityKg.present) {
      map['quantity_kg'] = Variable<double>(quantityKg.value);
    }
    if (capacityKg.present) {
      map['capacity_kg'] = Variable<double>(capacityKg.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DealerInventoryCompanion(')
          ..write('id: $id, ')
          ..write('dealerId: $dealerId, ')
          ..write('cropName: $cropName, ')
          ..write('quantityKg: $quantityKg, ')
          ..write('capacityKg: $capacityKg, ')
          ..write('location: $location, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _farmerIdMeta = const VerificationMeta(
    'farmerId',
  );
  @override
  late final GeneratedColumn<int> farmerId = GeneratedColumn<int>(
    'farmer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _dealerIdMeta = const VerificationMeta(
    'dealerId',
  );
  @override
  late final GeneratedColumn<int> dealerId = GeneratedColumn<int>(
    'dealer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _cropNameMeta = const VerificationMeta(
    'cropName',
  );
  @override
  late final GeneratedColumn<String> cropName = GeneratedColumn<String>(
    'crop_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityKgMeta = const VerificationMeta(
    'quantityKg',
  );
  @override
  late final GeneratedColumn<double> quantityKg = GeneratedColumn<double>(
    'quantity_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pricePerKgMeta = const VerificationMeta(
    'pricePerKg',
  );
  @override
  late final GeneratedColumn<double> pricePerKg = GeneratedColumn<double>(
    'price_per_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestDateMeta = const VerificationMeta(
    'requestDate',
  );
  @override
  late final GeneratedColumn<DateTime> requestDate = GeneratedColumn<DateTime>(
    'request_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completionDateMeta = const VerificationMeta(
    'completionDate',
  );
  @override
  late final GeneratedColumn<DateTime> completionDate =
      GeneratedColumn<DateTime>(
        'completion_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    farmerId,
    dealerId,
    cropName,
    quantityKg,
    pricePerKg,
    status,
    requestDate,
    completionDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('farmer_id')) {
      context.handle(
        _farmerIdMeta,
        farmerId.isAcceptableOrUnknown(data['farmer_id']!, _farmerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_farmerIdMeta);
    }
    if (data.containsKey('dealer_id')) {
      context.handle(
        _dealerIdMeta,
        dealerId.isAcceptableOrUnknown(data['dealer_id']!, _dealerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_dealerIdMeta);
    }
    if (data.containsKey('crop_name')) {
      context.handle(
        _cropNameMeta,
        cropName.isAcceptableOrUnknown(data['crop_name']!, _cropNameMeta),
      );
    } else if (isInserting) {
      context.missing(_cropNameMeta);
    }
    if (data.containsKey('quantity_kg')) {
      context.handle(
        _quantityKgMeta,
        quantityKg.isAcceptableOrUnknown(data['quantity_kg']!, _quantityKgMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityKgMeta);
    }
    if (data.containsKey('price_per_kg')) {
      context.handle(
        _pricePerKgMeta,
        pricePerKg.isAcceptableOrUnknown(
          data['price_per_kg']!,
          _pricePerKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pricePerKgMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('request_date')) {
      context.handle(
        _requestDateMeta,
        requestDate.isAcceptableOrUnknown(
          data['request_date']!,
          _requestDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requestDateMeta);
    }
    if (data.containsKey('completion_date')) {
      context.handle(
        _completionDateMeta,
        completionDate.isAcceptableOrUnknown(
          data['completion_date']!,
          _completionDateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      farmerId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}farmer_id'],
          )!,
      dealerId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}dealer_id'],
          )!,
      cropName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}crop_name'],
          )!,
      quantityKg:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}quantity_kg'],
          )!,
      pricePerKg:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}price_per_kg'],
          )!,
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}status'],
          )!,
      requestDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}request_date'],
          )!,
      completionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completion_date'],
      ),
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final int id;
  final int farmerId;
  final int dealerId;
  final String cropName;
  final double quantityKg;
  final double pricePerKg;
  final String status;
  final DateTime requestDate;
  final DateTime? completionDate;
  const Transaction({
    required this.id,
    required this.farmerId,
    required this.dealerId,
    required this.cropName,
    required this.quantityKg,
    required this.pricePerKg,
    required this.status,
    required this.requestDate,
    this.completionDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['farmer_id'] = Variable<int>(farmerId);
    map['dealer_id'] = Variable<int>(dealerId);
    map['crop_name'] = Variable<String>(cropName);
    map['quantity_kg'] = Variable<double>(quantityKg);
    map['price_per_kg'] = Variable<double>(pricePerKg);
    map['status'] = Variable<String>(status);
    map['request_date'] = Variable<DateTime>(requestDate);
    if (!nullToAbsent || completionDate != null) {
      map['completion_date'] = Variable<DateTime>(completionDate);
    }
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      farmerId: Value(farmerId),
      dealerId: Value(dealerId),
      cropName: Value(cropName),
      quantityKg: Value(quantityKg),
      pricePerKg: Value(pricePerKg),
      status: Value(status),
      requestDate: Value(requestDate),
      completionDate:
          completionDate == null && nullToAbsent
              ? const Value.absent()
              : Value(completionDate),
    );
  }

  factory Transaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<int>(json['id']),
      farmerId: serializer.fromJson<int>(json['farmerId']),
      dealerId: serializer.fromJson<int>(json['dealerId']),
      cropName: serializer.fromJson<String>(json['cropName']),
      quantityKg: serializer.fromJson<double>(json['quantityKg']),
      pricePerKg: serializer.fromJson<double>(json['pricePerKg']),
      status: serializer.fromJson<String>(json['status']),
      requestDate: serializer.fromJson<DateTime>(json['requestDate']),
      completionDate: serializer.fromJson<DateTime?>(json['completionDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'farmerId': serializer.toJson<int>(farmerId),
      'dealerId': serializer.toJson<int>(dealerId),
      'cropName': serializer.toJson<String>(cropName),
      'quantityKg': serializer.toJson<double>(quantityKg),
      'pricePerKg': serializer.toJson<double>(pricePerKg),
      'status': serializer.toJson<String>(status),
      'requestDate': serializer.toJson<DateTime>(requestDate),
      'completionDate': serializer.toJson<DateTime?>(completionDate),
    };
  }

  Transaction copyWith({
    int? id,
    int? farmerId,
    int? dealerId,
    String? cropName,
    double? quantityKg,
    double? pricePerKg,
    String? status,
    DateTime? requestDate,
    Value<DateTime?> completionDate = const Value.absent(),
  }) => Transaction(
    id: id ?? this.id,
    farmerId: farmerId ?? this.farmerId,
    dealerId: dealerId ?? this.dealerId,
    cropName: cropName ?? this.cropName,
    quantityKg: quantityKg ?? this.quantityKg,
    pricePerKg: pricePerKg ?? this.pricePerKg,
    status: status ?? this.status,
    requestDate: requestDate ?? this.requestDate,
    completionDate:
        completionDate.present ? completionDate.value : this.completionDate,
  );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      farmerId: data.farmerId.present ? data.farmerId.value : this.farmerId,
      dealerId: data.dealerId.present ? data.dealerId.value : this.dealerId,
      cropName: data.cropName.present ? data.cropName.value : this.cropName,
      quantityKg:
          data.quantityKg.present ? data.quantityKg.value : this.quantityKg,
      pricePerKg:
          data.pricePerKg.present ? data.pricePerKg.value : this.pricePerKg,
      status: data.status.present ? data.status.value : this.status,
      requestDate:
          data.requestDate.present ? data.requestDate.value : this.requestDate,
      completionDate:
          data.completionDate.present
              ? data.completionDate.value
              : this.completionDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('farmerId: $farmerId, ')
          ..write('dealerId: $dealerId, ')
          ..write('cropName: $cropName, ')
          ..write('quantityKg: $quantityKg, ')
          ..write('pricePerKg: $pricePerKg, ')
          ..write('status: $status, ')
          ..write('requestDate: $requestDate, ')
          ..write('completionDate: $completionDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    farmerId,
    dealerId,
    cropName,
    quantityKg,
    pricePerKg,
    status,
    requestDate,
    completionDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.farmerId == this.farmerId &&
          other.dealerId == this.dealerId &&
          other.cropName == this.cropName &&
          other.quantityKg == this.quantityKg &&
          other.pricePerKg == this.pricePerKg &&
          other.status == this.status &&
          other.requestDate == this.requestDate &&
          other.completionDate == this.completionDate);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<int> id;
  final Value<int> farmerId;
  final Value<int> dealerId;
  final Value<String> cropName;
  final Value<double> quantityKg;
  final Value<double> pricePerKg;
  final Value<String> status;
  final Value<DateTime> requestDate;
  final Value<DateTime?> completionDate;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.farmerId = const Value.absent(),
    this.dealerId = const Value.absent(),
    this.cropName = const Value.absent(),
    this.quantityKg = const Value.absent(),
    this.pricePerKg = const Value.absent(),
    this.status = const Value.absent(),
    this.requestDate = const Value.absent(),
    this.completionDate = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    required int farmerId,
    required int dealerId,
    required String cropName,
    required double quantityKg,
    required double pricePerKg,
    required String status,
    required DateTime requestDate,
    this.completionDate = const Value.absent(),
  }) : farmerId = Value(farmerId),
       dealerId = Value(dealerId),
       cropName = Value(cropName),
       quantityKg = Value(quantityKg),
       pricePerKg = Value(pricePerKg),
       status = Value(status),
       requestDate = Value(requestDate);
  static Insertable<Transaction> custom({
    Expression<int>? id,
    Expression<int>? farmerId,
    Expression<int>? dealerId,
    Expression<String>? cropName,
    Expression<double>? quantityKg,
    Expression<double>? pricePerKg,
    Expression<String>? status,
    Expression<DateTime>? requestDate,
    Expression<DateTime>? completionDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (farmerId != null) 'farmer_id': farmerId,
      if (dealerId != null) 'dealer_id': dealerId,
      if (cropName != null) 'crop_name': cropName,
      if (quantityKg != null) 'quantity_kg': quantityKg,
      if (pricePerKg != null) 'price_per_kg': pricePerKg,
      if (status != null) 'status': status,
      if (requestDate != null) 'request_date': requestDate,
      if (completionDate != null) 'completion_date': completionDate,
    });
  }

  TransactionsCompanion copyWith({
    Value<int>? id,
    Value<int>? farmerId,
    Value<int>? dealerId,
    Value<String>? cropName,
    Value<double>? quantityKg,
    Value<double>? pricePerKg,
    Value<String>? status,
    Value<DateTime>? requestDate,
    Value<DateTime?>? completionDate,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      farmerId: farmerId ?? this.farmerId,
      dealerId: dealerId ?? this.dealerId,
      cropName: cropName ?? this.cropName,
      quantityKg: quantityKg ?? this.quantityKg,
      pricePerKg: pricePerKg ?? this.pricePerKg,
      status: status ?? this.status,
      requestDate: requestDate ?? this.requestDate,
      completionDate: completionDate ?? this.completionDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (farmerId.present) {
      map['farmer_id'] = Variable<int>(farmerId.value);
    }
    if (dealerId.present) {
      map['dealer_id'] = Variable<int>(dealerId.value);
    }
    if (cropName.present) {
      map['crop_name'] = Variable<String>(cropName.value);
    }
    if (quantityKg.present) {
      map['quantity_kg'] = Variable<double>(quantityKg.value);
    }
    if (pricePerKg.present) {
      map['price_per_kg'] = Variable<double>(pricePerKg.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (requestDate.present) {
      map['request_date'] = Variable<DateTime>(requestDate.value);
    }
    if (completionDate.present) {
      map['completion_date'] = Variable<DateTime>(completionDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('farmerId: $farmerId, ')
          ..write('dealerId: $dealerId, ')
          ..write('cropName: $cropName, ')
          ..write('quantityKg: $quantityKg, ')
          ..write('pricePerKg: $pricePerKg, ')
          ..write('status: $status, ')
          ..write('requestDate: $requestDate, ')
          ..write('completionDate: $completionDate')
          ..write(')'))
        .toString();
  }
}

class $FraudReportsTable extends FraudReports
    with TableInfo<$FraudReportsTable, FraudReport> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FraudReportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _farmerIdMeta = const VerificationMeta(
    'farmerId',
  );
  @override
  late final GeneratedColumn<int> farmerId = GeneratedColumn<int>(
    'farmer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _dealerIdMeta = const VerificationMeta(
    'dealerId',
  );
  @override
  late final GeneratedColumn<int> dealerId = GeneratedColumn<int>(
    'dealer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _transactionIdMeta = const VerificationMeta(
    'transactionId',
  );
  @override
  late final GeneratedColumn<int> transactionId = GeneratedColumn<int>(
    'transaction_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES transactions (id)',
    ),
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _reportedAtMeta = const VerificationMeta(
    'reportedAt',
  );
  @override
  late final GeneratedColumn<DateTime> reportedAt = GeneratedColumn<DateTime>(
    'reported_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    farmerId,
    dealerId,
    transactionId,
    reason,
    status,
    reportedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fraud_reports';
  @override
  VerificationContext validateIntegrity(
    Insertable<FraudReport> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('farmer_id')) {
      context.handle(
        _farmerIdMeta,
        farmerId.isAcceptableOrUnknown(data['farmer_id']!, _farmerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_farmerIdMeta);
    }
    if (data.containsKey('dealer_id')) {
      context.handle(
        _dealerIdMeta,
        dealerId.isAcceptableOrUnknown(data['dealer_id']!, _dealerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_dealerIdMeta);
    }
    if (data.containsKey('transaction_id')) {
      context.handle(
        _transactionIdMeta,
        transactionId.isAcceptableOrUnknown(
          data['transaction_id']!,
          _transactionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionIdMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('reported_at')) {
      context.handle(
        _reportedAtMeta,
        reportedAt.isAcceptableOrUnknown(data['reported_at']!, _reportedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reportedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FraudReport map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FraudReport(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      farmerId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}farmer_id'],
          )!,
      dealerId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}dealer_id'],
          )!,
      transactionId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}transaction_id'],
          )!,
      reason:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}reason'],
          )!,
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}status'],
          )!,
      reportedAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}reported_at'],
          )!,
    );
  }

  @override
  $FraudReportsTable createAlias(String alias) {
    return $FraudReportsTable(attachedDatabase, alias);
  }
}

class FraudReport extends DataClass implements Insertable<FraudReport> {
  final int id;
  final int farmerId;
  final int dealerId;
  final int transactionId;
  final String reason;
  final String status;
  final DateTime reportedAt;
  const FraudReport({
    required this.id,
    required this.farmerId,
    required this.dealerId,
    required this.transactionId,
    required this.reason,
    required this.status,
    required this.reportedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['farmer_id'] = Variable<int>(farmerId);
    map['dealer_id'] = Variable<int>(dealerId);
    map['transaction_id'] = Variable<int>(transactionId);
    map['reason'] = Variable<String>(reason);
    map['status'] = Variable<String>(status);
    map['reported_at'] = Variable<DateTime>(reportedAt);
    return map;
  }

  FraudReportsCompanion toCompanion(bool nullToAbsent) {
    return FraudReportsCompanion(
      id: Value(id),
      farmerId: Value(farmerId),
      dealerId: Value(dealerId),
      transactionId: Value(transactionId),
      reason: Value(reason),
      status: Value(status),
      reportedAt: Value(reportedAt),
    );
  }

  factory FraudReport.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FraudReport(
      id: serializer.fromJson<int>(json['id']),
      farmerId: serializer.fromJson<int>(json['farmerId']),
      dealerId: serializer.fromJson<int>(json['dealerId']),
      transactionId: serializer.fromJson<int>(json['transactionId']),
      reason: serializer.fromJson<String>(json['reason']),
      status: serializer.fromJson<String>(json['status']),
      reportedAt: serializer.fromJson<DateTime>(json['reportedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'farmerId': serializer.toJson<int>(farmerId),
      'dealerId': serializer.toJson<int>(dealerId),
      'transactionId': serializer.toJson<int>(transactionId),
      'reason': serializer.toJson<String>(reason),
      'status': serializer.toJson<String>(status),
      'reportedAt': serializer.toJson<DateTime>(reportedAt),
    };
  }

  FraudReport copyWith({
    int? id,
    int? farmerId,
    int? dealerId,
    int? transactionId,
    String? reason,
    String? status,
    DateTime? reportedAt,
  }) => FraudReport(
    id: id ?? this.id,
    farmerId: farmerId ?? this.farmerId,
    dealerId: dealerId ?? this.dealerId,
    transactionId: transactionId ?? this.transactionId,
    reason: reason ?? this.reason,
    status: status ?? this.status,
    reportedAt: reportedAt ?? this.reportedAt,
  );
  FraudReport copyWithCompanion(FraudReportsCompanion data) {
    return FraudReport(
      id: data.id.present ? data.id.value : this.id,
      farmerId: data.farmerId.present ? data.farmerId.value : this.farmerId,
      dealerId: data.dealerId.present ? data.dealerId.value : this.dealerId,
      transactionId:
          data.transactionId.present
              ? data.transactionId.value
              : this.transactionId,
      reason: data.reason.present ? data.reason.value : this.reason,
      status: data.status.present ? data.status.value : this.status,
      reportedAt:
          data.reportedAt.present ? data.reportedAt.value : this.reportedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FraudReport(')
          ..write('id: $id, ')
          ..write('farmerId: $farmerId, ')
          ..write('dealerId: $dealerId, ')
          ..write('transactionId: $transactionId, ')
          ..write('reason: $reason, ')
          ..write('status: $status, ')
          ..write('reportedAt: $reportedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    farmerId,
    dealerId,
    transactionId,
    reason,
    status,
    reportedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FraudReport &&
          other.id == this.id &&
          other.farmerId == this.farmerId &&
          other.dealerId == this.dealerId &&
          other.transactionId == this.transactionId &&
          other.reason == this.reason &&
          other.status == this.status &&
          other.reportedAt == this.reportedAt);
}

class FraudReportsCompanion extends UpdateCompanion<FraudReport> {
  final Value<int> id;
  final Value<int> farmerId;
  final Value<int> dealerId;
  final Value<int> transactionId;
  final Value<String> reason;
  final Value<String> status;
  final Value<DateTime> reportedAt;
  const FraudReportsCompanion({
    this.id = const Value.absent(),
    this.farmerId = const Value.absent(),
    this.dealerId = const Value.absent(),
    this.transactionId = const Value.absent(),
    this.reason = const Value.absent(),
    this.status = const Value.absent(),
    this.reportedAt = const Value.absent(),
  });
  FraudReportsCompanion.insert({
    this.id = const Value.absent(),
    required int farmerId,
    required int dealerId,
    required int transactionId,
    required String reason,
    this.status = const Value.absent(),
    required DateTime reportedAt,
  }) : farmerId = Value(farmerId),
       dealerId = Value(dealerId),
       transactionId = Value(transactionId),
       reason = Value(reason),
       reportedAt = Value(reportedAt);
  static Insertable<FraudReport> custom({
    Expression<int>? id,
    Expression<int>? farmerId,
    Expression<int>? dealerId,
    Expression<int>? transactionId,
    Expression<String>? reason,
    Expression<String>? status,
    Expression<DateTime>? reportedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (farmerId != null) 'farmer_id': farmerId,
      if (dealerId != null) 'dealer_id': dealerId,
      if (transactionId != null) 'transaction_id': transactionId,
      if (reason != null) 'reason': reason,
      if (status != null) 'status': status,
      if (reportedAt != null) 'reported_at': reportedAt,
    });
  }

  FraudReportsCompanion copyWith({
    Value<int>? id,
    Value<int>? farmerId,
    Value<int>? dealerId,
    Value<int>? transactionId,
    Value<String>? reason,
    Value<String>? status,
    Value<DateTime>? reportedAt,
  }) {
    return FraudReportsCompanion(
      id: id ?? this.id,
      farmerId: farmerId ?? this.farmerId,
      dealerId: dealerId ?? this.dealerId,
      transactionId: transactionId ?? this.transactionId,
      reason: reason ?? this.reason,
      status: status ?? this.status,
      reportedAt: reportedAt ?? this.reportedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (farmerId.present) {
      map['farmer_id'] = Variable<int>(farmerId.value);
    }
    if (dealerId.present) {
      map['dealer_id'] = Variable<int>(dealerId.value);
    }
    if (transactionId.present) {
      map['transaction_id'] = Variable<int>(transactionId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (reportedAt.present) {
      map['reported_at'] = Variable<DateTime>(reportedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FraudReportsCompanion(')
          ..write('id: $id, ')
          ..write('farmerId: $farmerId, ')
          ..write('dealerId: $dealerId, ')
          ..write('transactionId: $transactionId, ')
          ..write('reason: $reason, ')
          ..write('status: $status, ')
          ..write('reportedAt: $reportedAt')
          ..write(')'))
        .toString();
  }
}

class $ComplaintsTable extends Complaints
    with TableInfo<$ComplaintsTable, Complaint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComplaintsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    category,
    description,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'complaints';
  @override
  VerificationContext validateIntegrity(
    Insertable<Complaint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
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
  Complaint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Complaint(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      userId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}user_id'],
          )!,
      category:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}category'],
          )!,
      description:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}description'],
          )!,
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}status'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  $ComplaintsTable createAlias(String alias) {
    return $ComplaintsTable(attachedDatabase, alias);
  }
}

class Complaint extends DataClass implements Insertable<Complaint> {
  final int id;
  final int userId;
  final String category;
  final String description;
  final String status;
  final DateTime createdAt;
  const Complaint({
    required this.id,
    required this.userId,
    required this.category,
    required this.description,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['user_id'] = Variable<int>(userId);
    map['category'] = Variable<String>(category);
    map['description'] = Variable<String>(description);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ComplaintsCompanion toCompanion(bool nullToAbsent) {
    return ComplaintsCompanion(
      id: Value(id),
      userId: Value(userId),
      category: Value(category),
      description: Value(description),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory Complaint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Complaint(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<int>(json['userId']),
      category: serializer.fromJson<String>(json['category']),
      description: serializer.fromJson<String>(json['description']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'userId': serializer.toJson<int>(userId),
      'category': serializer.toJson<String>(category),
      'description': serializer.toJson<String>(description),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Complaint copyWith({
    int? id,
    int? userId,
    String? category,
    String? description,
    String? status,
    DateTime? createdAt,
  }) => Complaint(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    category: category ?? this.category,
    description: description ?? this.description,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  Complaint copyWithCompanion(ComplaintsCompanion data) {
    return Complaint(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      category: data.category.present ? data.category.value : this.category,
      description:
          data.description.present ? data.description.value : this.description,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Complaint(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, userId, category, description, status, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Complaint &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.category == this.category &&
          other.description == this.description &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class ComplaintsCompanion extends UpdateCompanion<Complaint> {
  final Value<int> id;
  final Value<int> userId;
  final Value<String> category;
  final Value<String> description;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const ComplaintsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.category = const Value.absent(),
    this.description = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ComplaintsCompanion.insert({
    this.id = const Value.absent(),
    required int userId,
    required String category,
    required String description,
    this.status = const Value.absent(),
    required DateTime createdAt,
  }) : userId = Value(userId),
       category = Value(category),
       description = Value(description),
       createdAt = Value(createdAt);
  static Insertable<Complaint> custom({
    Expression<int>? id,
    Expression<int>? userId,
    Expression<String>? category,
    Expression<String>? description,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (category != null) 'category': category,
      if (description != null) 'description': description,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ComplaintsCompanion copyWith({
    Value<int>? id,
    Value<int>? userId,
    Value<String>? category,
    Value<String>? description,
    Value<String>? status,
    Value<DateTime>? createdAt,
  }) {
    return ComplaintsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      category: category ?? this.category,
      description: description ?? this.description,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComplaintsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ScannedItemsTable scannedItems = $ScannedItemsTable(this);
  late final $CachedPricesTable cachedPrices = $CachedPricesTable(this);
  late final $UsersTable users = $UsersTable(this);
  late final $DealerInventoryTable dealerInventory = $DealerInventoryTable(
    this,
  );
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $FraudReportsTable fraudReports = $FraudReportsTable(this);
  late final $ComplaintsTable complaints = $ComplaintsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    scannedItems,
    cachedPrices,
    users,
    dealerInventory,
    transactions,
    fraudReports,
    complaints,
  ];
}

typedef $$ScannedItemsTableCreateCompanionBuilder =
    ScannedItemsCompanion Function({
      Value<int> id,
      required String cropName,
      required int freshnessScore,
      required String qualityLabel,
      required double currentMarketPrice,
      required double predictedFuturePrice,
      required double storageCostPerDay,
      required int shelfLifeDays,
      required String recommendation,
      required double profitGain,
      required DateTime scannedAt,
      Value<String?> imagePath,
    });
typedef $$ScannedItemsTableUpdateCompanionBuilder =
    ScannedItemsCompanion Function({
      Value<int> id,
      Value<String> cropName,
      Value<int> freshnessScore,
      Value<String> qualityLabel,
      Value<double> currentMarketPrice,
      Value<double> predictedFuturePrice,
      Value<double> storageCostPerDay,
      Value<int> shelfLifeDays,
      Value<String> recommendation,
      Value<double> profitGain,
      Value<DateTime> scannedAt,
      Value<String?> imagePath,
    });

class $$ScannedItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ScannedItemsTable> {
  $$ScannedItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get freshnessScore => $composableBuilder(
    column: $table.freshnessScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qualityLabel => $composableBuilder(
    column: $table.qualityLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentMarketPrice => $composableBuilder(
    column: $table.currentMarketPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get predictedFuturePrice => $composableBuilder(
    column: $table.predictedFuturePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get storageCostPerDay => $composableBuilder(
    column: $table.storageCostPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shelfLifeDays => $composableBuilder(
    column: $table.shelfLifeDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recommendation => $composableBuilder(
    column: $table.recommendation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get profitGain => $composableBuilder(
    column: $table.profitGain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scannedAt => $composableBuilder(
    column: $table.scannedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ScannedItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ScannedItemsTable> {
  $$ScannedItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get freshnessScore => $composableBuilder(
    column: $table.freshnessScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qualityLabel => $composableBuilder(
    column: $table.qualityLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentMarketPrice => $composableBuilder(
    column: $table.currentMarketPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get predictedFuturePrice => $composableBuilder(
    column: $table.predictedFuturePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get storageCostPerDay => $composableBuilder(
    column: $table.storageCostPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shelfLifeDays => $composableBuilder(
    column: $table.shelfLifeDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recommendation => $composableBuilder(
    column: $table.recommendation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get profitGain => $composableBuilder(
    column: $table.profitGain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scannedAt => $composableBuilder(
    column: $table.scannedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ScannedItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScannedItemsTable> {
  $$ScannedItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cropName =>
      $composableBuilder(column: $table.cropName, builder: (column) => column);

  GeneratedColumn<int> get freshnessScore => $composableBuilder(
    column: $table.freshnessScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get qualityLabel => $composableBuilder(
    column: $table.qualityLabel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentMarketPrice => $composableBuilder(
    column: $table.currentMarketPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get predictedFuturePrice => $composableBuilder(
    column: $table.predictedFuturePrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get storageCostPerDay => $composableBuilder(
    column: $table.storageCostPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get shelfLifeDays => $composableBuilder(
    column: $table.shelfLifeDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recommendation => $composableBuilder(
    column: $table.recommendation,
    builder: (column) => column,
  );

  GeneratedColumn<double> get profitGain => $composableBuilder(
    column: $table.profitGain,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get scannedAt =>
      $composableBuilder(column: $table.scannedAt, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);
}

class $$ScannedItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScannedItemsTable,
          ScannedItem,
          $$ScannedItemsTableFilterComposer,
          $$ScannedItemsTableOrderingComposer,
          $$ScannedItemsTableAnnotationComposer,
          $$ScannedItemsTableCreateCompanionBuilder,
          $$ScannedItemsTableUpdateCompanionBuilder,
          (
            ScannedItem,
            BaseReferences<_$AppDatabase, $ScannedItemsTable, ScannedItem>,
          ),
          ScannedItem,
          PrefetchHooks Function()
        > {
  $$ScannedItemsTableTableManager(_$AppDatabase db, $ScannedItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ScannedItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ScannedItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$ScannedItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> cropName = const Value.absent(),
                Value<int> freshnessScore = const Value.absent(),
                Value<String> qualityLabel = const Value.absent(),
                Value<double> currentMarketPrice = const Value.absent(),
                Value<double> predictedFuturePrice = const Value.absent(),
                Value<double> storageCostPerDay = const Value.absent(),
                Value<int> shelfLifeDays = const Value.absent(),
                Value<String> recommendation = const Value.absent(),
                Value<double> profitGain = const Value.absent(),
                Value<DateTime> scannedAt = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
              }) => ScannedItemsCompanion(
                id: id,
                cropName: cropName,
                freshnessScore: freshnessScore,
                qualityLabel: qualityLabel,
                currentMarketPrice: currentMarketPrice,
                predictedFuturePrice: predictedFuturePrice,
                storageCostPerDay: storageCostPerDay,
                shelfLifeDays: shelfLifeDays,
                recommendation: recommendation,
                profitGain: profitGain,
                scannedAt: scannedAt,
                imagePath: imagePath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String cropName,
                required int freshnessScore,
                required String qualityLabel,
                required double currentMarketPrice,
                required double predictedFuturePrice,
                required double storageCostPerDay,
                required int shelfLifeDays,
                required String recommendation,
                required double profitGain,
                required DateTime scannedAt,
                Value<String?> imagePath = const Value.absent(),
              }) => ScannedItemsCompanion.insert(
                id: id,
                cropName: cropName,
                freshnessScore: freshnessScore,
                qualityLabel: qualityLabel,
                currentMarketPrice: currentMarketPrice,
                predictedFuturePrice: predictedFuturePrice,
                storageCostPerDay: storageCostPerDay,
                shelfLifeDays: shelfLifeDays,
                recommendation: recommendation,
                profitGain: profitGain,
                scannedAt: scannedAt,
                imagePath: imagePath,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ScannedItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScannedItemsTable,
      ScannedItem,
      $$ScannedItemsTableFilterComposer,
      $$ScannedItemsTableOrderingComposer,
      $$ScannedItemsTableAnnotationComposer,
      $$ScannedItemsTableCreateCompanionBuilder,
      $$ScannedItemsTableUpdateCompanionBuilder,
      (
        ScannedItem,
        BaseReferences<_$AppDatabase, $ScannedItemsTable, ScannedItem>,
      ),
      ScannedItem,
      PrefetchHooks Function()
    >;
typedef $$CachedPricesTableCreateCompanionBuilder =
    CachedPricesCompanion Function({
      Value<int> id,
      required String cropName,
      required String district,
      required double minPrice,
      required double maxPrice,
      required double modalPrice,
      required DateTime fetchedAt,
      Value<bool> isStale,
    });
typedef $$CachedPricesTableUpdateCompanionBuilder =
    CachedPricesCompanion Function({
      Value<int> id,
      Value<String> cropName,
      Value<String> district,
      Value<double> minPrice,
      Value<double> maxPrice,
      Value<double> modalPrice,
      Value<DateTime> fetchedAt,
      Value<bool> isStale,
    });

class $$CachedPricesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedPricesTable> {
  $$CachedPricesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minPrice => $composableBuilder(
    column: $table.minPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxPrice => $composableBuilder(
    column: $table.maxPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get modalPrice => $composableBuilder(
    column: $table.modalPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isStale => $composableBuilder(
    column: $table.isStale,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedPricesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedPricesTable> {
  $$CachedPricesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minPrice => $composableBuilder(
    column: $table.minPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxPrice => $composableBuilder(
    column: $table.maxPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get modalPrice => $composableBuilder(
    column: $table.modalPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isStale => $composableBuilder(
    column: $table.isStale,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedPricesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedPricesTable> {
  $$CachedPricesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cropName =>
      $composableBuilder(column: $table.cropName, builder: (column) => column);

  GeneratedColumn<String> get district =>
      $composableBuilder(column: $table.district, builder: (column) => column);

  GeneratedColumn<double> get minPrice =>
      $composableBuilder(column: $table.minPrice, builder: (column) => column);

  GeneratedColumn<double> get maxPrice =>
      $composableBuilder(column: $table.maxPrice, builder: (column) => column);

  GeneratedColumn<double> get modalPrice => $composableBuilder(
    column: $table.modalPrice,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => column);

  GeneratedColumn<bool> get isStale =>
      $composableBuilder(column: $table.isStale, builder: (column) => column);
}

class $$CachedPricesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedPricesTable,
          CachedPrice,
          $$CachedPricesTableFilterComposer,
          $$CachedPricesTableOrderingComposer,
          $$CachedPricesTableAnnotationComposer,
          $$CachedPricesTableCreateCompanionBuilder,
          $$CachedPricesTableUpdateCompanionBuilder,
          (
            CachedPrice,
            BaseReferences<_$AppDatabase, $CachedPricesTable, CachedPrice>,
          ),
          CachedPrice,
          PrefetchHooks Function()
        > {
  $$CachedPricesTableTableManager(_$AppDatabase db, $CachedPricesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$CachedPricesTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$CachedPricesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$CachedPricesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> cropName = const Value.absent(),
                Value<String> district = const Value.absent(),
                Value<double> minPrice = const Value.absent(),
                Value<double> maxPrice = const Value.absent(),
                Value<double> modalPrice = const Value.absent(),
                Value<DateTime> fetchedAt = const Value.absent(),
                Value<bool> isStale = const Value.absent(),
              }) => CachedPricesCompanion(
                id: id,
                cropName: cropName,
                district: district,
                minPrice: minPrice,
                maxPrice: maxPrice,
                modalPrice: modalPrice,
                fetchedAt: fetchedAt,
                isStale: isStale,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String cropName,
                required String district,
                required double minPrice,
                required double maxPrice,
                required double modalPrice,
                required DateTime fetchedAt,
                Value<bool> isStale = const Value.absent(),
              }) => CachedPricesCompanion.insert(
                id: id,
                cropName: cropName,
                district: district,
                minPrice: minPrice,
                maxPrice: maxPrice,
                modalPrice: modalPrice,
                fetchedAt: fetchedAt,
                isStale: isStale,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedPricesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedPricesTable,
      CachedPrice,
      $$CachedPricesTableFilterComposer,
      $$CachedPricesTableOrderingComposer,
      $$CachedPricesTableAnnotationComposer,
      $$CachedPricesTableCreateCompanionBuilder,
      $$CachedPricesTableUpdateCompanionBuilder,
      (
        CachedPrice,
        BaseReferences<_$AppDatabase, $CachedPricesTable, CachedPrice>,
      ),
      CachedPrice,
      PrefetchHooks Function()
    >;
typedef $$UsersTableCreateCompanionBuilder =
    UsersCompanion Function({
      Value<int> id,
      required String name,
      required String phone,
      required String role,
      required String district,
      required String pin,
      Value<String> category,
    });
typedef $$UsersTableUpdateCompanionBuilder =
    UsersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> phone,
      Value<String> role,
      Value<String> district,
      Value<String> pin,
      Value<String> category,
    });

final class $$UsersTableReferences
    extends BaseReferences<_$AppDatabase, $UsersTable, User> {
  $$UsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DealerInventoryTable, List<DealerItem>>
  _dealerInventoryRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dealerInventory,
    aliasName: $_aliasNameGenerator(db.users.id, db.dealerInventory.dealerId),
  );

  $$DealerInventoryTableProcessedTableManager get dealerInventoryRefs {
    final manager = $$DealerInventoryTableTableManager(
      $_db,
      $_db.dealerInventory,
    ).filter((f) => f.dealerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _dealerInventoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ComplaintsTable, List<Complaint>>
  _complaintsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.complaints,
    aliasName: $_aliasNameGenerator(db.users.id, db.complaints.userId),
  );

  $$ComplaintsTableProcessedTableManager get complaintsRefs {
    final manager = $$ComplaintsTableTableManager(
      $_db,
      $_db.complaints,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_complaintsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pin => $composableBuilder(
    column: $table.pin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> dealerInventoryRefs(
    Expression<bool> Function($$DealerInventoryTableFilterComposer f) f,
  ) {
    final $$DealerInventoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dealerInventory,
      getReferencedColumn: (t) => t.dealerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DealerInventoryTableFilterComposer(
            $db: $db,
            $table: $db.dealerInventory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> complaintsRefs(
    Expression<bool> Function($$ComplaintsTableFilterComposer f) f,
  ) {
    final $$ComplaintsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableFilterComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pin => $composableBuilder(
    column: $table.pin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get district =>
      $composableBuilder(column: $table.district, builder: (column) => column);

  GeneratedColumn<String> get pin =>
      $composableBuilder(column: $table.pin, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  Expression<T> dealerInventoryRefs<T extends Object>(
    Expression<T> Function($$DealerInventoryTableAnnotationComposer a) f,
  ) {
    final $$DealerInventoryTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dealerInventory,
      getReferencedColumn: (t) => t.dealerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DealerInventoryTableAnnotationComposer(
            $db: $db,
            $table: $db.dealerInventory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> complaintsRefs<T extends Object>(
    Expression<T> Function($$ComplaintsTableAnnotationComposer a) f,
  ) {
    final $$ComplaintsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.complaints,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ComplaintsTableAnnotationComposer(
            $db: $db,
            $table: $db.complaints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          User,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (User, $$UsersTableReferences),
          User,
          PrefetchHooks Function({
            bool dealerInventoryRefs,
            bool complaintsRefs,
          })
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> district = const Value.absent(),
                Value<String> pin = const Value.absent(),
                Value<String> category = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                name: name,
                phone: phone,
                role: role,
                district: district,
                pin: pin,
                category: category,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String phone,
                required String role,
                required String district,
                required String pin,
                Value<String> category = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                name: name,
                phone: phone,
                role: role,
                district: district,
                pin: pin,
                category: category,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$UsersTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            dealerInventoryRefs = false,
            complaintsRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (dealerInventoryRefs) db.dealerInventory,
                if (complaintsRefs) db.complaints,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (dealerInventoryRefs)
                    await $_getPrefetchedData<User, $UsersTable, DealerItem>(
                      currentTable: table,
                      referencedTable: $$UsersTableReferences
                          ._dealerInventoryRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).dealerInventoryRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.dealerId == item.id,
                          ),
                      typedResults: items,
                    ),
                  if (complaintsRefs)
                    await $_getPrefetchedData<User, $UsersTable, Complaint>(
                      currentTable: table,
                      referencedTable: $$UsersTableReferences
                          ._complaintsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).complaintsRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) =>
                              referencedItems.where((e) => e.userId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      User,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (User, $$UsersTableReferences),
      User,
      PrefetchHooks Function({bool dealerInventoryRefs, bool complaintsRefs})
    >;
typedef $$DealerInventoryTableCreateCompanionBuilder =
    DealerInventoryCompanion Function({
      Value<int> id,
      required int dealerId,
      required String cropName,
      required double quantityKg,
      Value<double> capacityKg,
      Value<String> location,
      required DateTime lastUpdated,
    });
typedef $$DealerInventoryTableUpdateCompanionBuilder =
    DealerInventoryCompanion Function({
      Value<int> id,
      Value<int> dealerId,
      Value<String> cropName,
      Value<double> quantityKg,
      Value<double> capacityKg,
      Value<String> location,
      Value<DateTime> lastUpdated,
    });

final class $$DealerInventoryTableReferences
    extends BaseReferences<_$AppDatabase, $DealerInventoryTable, DealerItem> {
  $$DealerInventoryTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsersTable _dealerIdTable(_$AppDatabase db) => db.users.createAlias(
    $_aliasNameGenerator(db.dealerInventory.dealerId, db.users.id),
  );

  $$UsersTableProcessedTableManager get dealerId {
    final $_column = $_itemColumn<int>('dealer_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dealerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DealerInventoryTableFilterComposer
    extends Composer<_$AppDatabase, $DealerInventoryTable> {
  $$DealerInventoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get capacityKg => $composableBuilder(
    column: $table.capacityKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get dealerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dealerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DealerInventoryTableOrderingComposer
    extends Composer<_$AppDatabase, $DealerInventoryTable> {
  $$DealerInventoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get capacityKg => $composableBuilder(
    column: $table.capacityKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get dealerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dealerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DealerInventoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $DealerInventoryTable> {
  $$DealerInventoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cropName =>
      $composableBuilder(column: $table.cropName, builder: (column) => column);

  GeneratedColumn<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get capacityKg => $composableBuilder(
    column: $table.capacityKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => column,
  );

  $$UsersTableAnnotationComposer get dealerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dealerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DealerInventoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DealerInventoryTable,
          DealerItem,
          $$DealerInventoryTableFilterComposer,
          $$DealerInventoryTableOrderingComposer,
          $$DealerInventoryTableAnnotationComposer,
          $$DealerInventoryTableCreateCompanionBuilder,
          $$DealerInventoryTableUpdateCompanionBuilder,
          (DealerItem, $$DealerInventoryTableReferences),
          DealerItem,
          PrefetchHooks Function({bool dealerId})
        > {
  $$DealerInventoryTableTableManager(
    _$AppDatabase db,
    $DealerInventoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$DealerInventoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$DealerInventoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$DealerInventoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> dealerId = const Value.absent(),
                Value<String> cropName = const Value.absent(),
                Value<double> quantityKg = const Value.absent(),
                Value<double> capacityKg = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<DateTime> lastUpdated = const Value.absent(),
              }) => DealerInventoryCompanion(
                id: id,
                dealerId: dealerId,
                cropName: cropName,
                quantityKg: quantityKg,
                capacityKg: capacityKg,
                location: location,
                lastUpdated: lastUpdated,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int dealerId,
                required String cropName,
                required double quantityKg,
                Value<double> capacityKg = const Value.absent(),
                Value<String> location = const Value.absent(),
                required DateTime lastUpdated,
              }) => DealerInventoryCompanion.insert(
                id: id,
                dealerId: dealerId,
                cropName: cropName,
                quantityKg: quantityKg,
                capacityKg: capacityKg,
                location: location,
                lastUpdated: lastUpdated,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$DealerInventoryTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({dealerId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (dealerId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.dealerId,
                            referencedTable: $$DealerInventoryTableReferences
                                ._dealerIdTable(db),
                            referencedColumn:
                                $$DealerInventoryTableReferences
                                    ._dealerIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DealerInventoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DealerInventoryTable,
      DealerItem,
      $$DealerInventoryTableFilterComposer,
      $$DealerInventoryTableOrderingComposer,
      $$DealerInventoryTableAnnotationComposer,
      $$DealerInventoryTableCreateCompanionBuilder,
      $$DealerInventoryTableUpdateCompanionBuilder,
      (DealerItem, $$DealerInventoryTableReferences),
      DealerItem,
      PrefetchHooks Function({bool dealerId})
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      required int farmerId,
      required int dealerId,
      required String cropName,
      required double quantityKg,
      required double pricePerKg,
      required String status,
      required DateTime requestDate,
      Value<DateTime?> completionDate,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      Value<int> farmerId,
      Value<int> dealerId,
      Value<String> cropName,
      Value<double> quantityKg,
      Value<double> pricePerKg,
      Value<String> status,
      Value<DateTime> requestDate,
      Value<DateTime?> completionDate,
    });

final class $$TransactionsTableReferences
    extends BaseReferences<_$AppDatabase, $TransactionsTable, Transaction> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _farmerIdTable(_$AppDatabase db) => db.users.createAlias(
    $_aliasNameGenerator(db.transactions.farmerId, db.users.id),
  );

  $$UsersTableProcessedTableManager get farmerId {
    final $_column = $_itemColumn<int>('farmer_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_farmerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _dealerIdTable(_$AppDatabase db) => db.users.createAlias(
    $_aliasNameGenerator(db.transactions.dealerId, db.users.id),
  );

  $$UsersTableProcessedTableManager get dealerId {
    final $_column = $_itemColumn<int>('dealer_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dealerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$FraudReportsTable, List<FraudReport>>
  _fraudReportsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fraudReports,
    aliasName: $_aliasNameGenerator(
      db.transactions.id,
      db.fraudReports.transactionId,
    ),
  );

  $$FraudReportsTableProcessedTableManager get fraudReportsRefs {
    final manager = $$FraudReportsTableTableManager(
      $_db,
      $_db.fraudReports,
    ).filter((f) => f.transactionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_fraudReportsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pricePerKg => $composableBuilder(
    column: $table.pricePerKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get requestDate => $composableBuilder(
    column: $table.requestDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completionDate => $composableBuilder(
    column: $table.completionDate,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get farmerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get dealerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dealerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> fraudReportsRefs(
    Expression<bool> Function($$FraudReportsTableFilterComposer f) f,
  ) {
    final $$FraudReportsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fraudReports,
      getReferencedColumn: (t) => t.transactionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FraudReportsTableFilterComposer(
            $db: $db,
            $table: $db.fraudReports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pricePerKg => $composableBuilder(
    column: $table.pricePerKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get requestDate => $composableBuilder(
    column: $table.requestDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completionDate => $composableBuilder(
    column: $table.completionDate,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get farmerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get dealerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dealerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cropName =>
      $composableBuilder(column: $table.cropName, builder: (column) => column);

  GeneratedColumn<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pricePerKg => $composableBuilder(
    column: $table.pricePerKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get requestDate => $composableBuilder(
    column: $table.requestDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completionDate => $composableBuilder(
    column: $table.completionDate,
    builder: (column) => column,
  );

  $$UsersTableAnnotationComposer get farmerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get dealerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dealerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> fraudReportsRefs<T extends Object>(
    Expression<T> Function($$FraudReportsTableAnnotationComposer a) f,
  ) {
    final $$FraudReportsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fraudReports,
      getReferencedColumn: (t) => t.transactionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FraudReportsTableAnnotationComposer(
            $db: $db,
            $table: $db.fraudReports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          Transaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (Transaction, $$TransactionsTableReferences),
          Transaction,
          PrefetchHooks Function({
            bool farmerId,
            bool dealerId,
            bool fraudReportsRefs,
          })
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> farmerId = const Value.absent(),
                Value<int> dealerId = const Value.absent(),
                Value<String> cropName = const Value.absent(),
                Value<double> quantityKg = const Value.absent(),
                Value<double> pricePerKg = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> requestDate = const Value.absent(),
                Value<DateTime?> completionDate = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                farmerId: farmerId,
                dealerId: dealerId,
                cropName: cropName,
                quantityKg: quantityKg,
                pricePerKg: pricePerKg,
                status: status,
                requestDate: requestDate,
                completionDate: completionDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int farmerId,
                required int dealerId,
                required String cropName,
                required double quantityKg,
                required double pricePerKg,
                required String status,
                required DateTime requestDate,
                Value<DateTime?> completionDate = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                farmerId: farmerId,
                dealerId: dealerId,
                cropName: cropName,
                quantityKg: quantityKg,
                pricePerKg: pricePerKg,
                status: status,
                requestDate: requestDate,
                completionDate: completionDate,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$TransactionsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            farmerId = false,
            dealerId = false,
            fraudReportsRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (fraudReportsRefs) db.fraudReports],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (farmerId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.farmerId,
                            referencedTable: $$TransactionsTableReferences
                                ._farmerIdTable(db),
                            referencedColumn:
                                $$TransactionsTableReferences
                                    ._farmerIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (dealerId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.dealerId,
                            referencedTable: $$TransactionsTableReferences
                                ._dealerIdTable(db),
                            referencedColumn:
                                $$TransactionsTableReferences
                                    ._dealerIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (fraudReportsRefs)
                    await $_getPrefetchedData<
                      Transaction,
                      $TransactionsTable,
                      FraudReport
                    >(
                      currentTable: table,
                      referencedTable: $$TransactionsTableReferences
                          ._fraudReportsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$TransactionsTableReferences(
                                db,
                                table,
                                p0,
                              ).fraudReportsRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.transactionId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      Transaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (Transaction, $$TransactionsTableReferences),
      Transaction,
      PrefetchHooks Function({
        bool farmerId,
        bool dealerId,
        bool fraudReportsRefs,
      })
    >;
typedef $$FraudReportsTableCreateCompanionBuilder =
    FraudReportsCompanion Function({
      Value<int> id,
      required int farmerId,
      required int dealerId,
      required int transactionId,
      required String reason,
      Value<String> status,
      required DateTime reportedAt,
    });
typedef $$FraudReportsTableUpdateCompanionBuilder =
    FraudReportsCompanion Function({
      Value<int> id,
      Value<int> farmerId,
      Value<int> dealerId,
      Value<int> transactionId,
      Value<String> reason,
      Value<String> status,
      Value<DateTime> reportedAt,
    });

final class $$FraudReportsTableReferences
    extends BaseReferences<_$AppDatabase, $FraudReportsTable, FraudReport> {
  $$FraudReportsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _farmerIdTable(_$AppDatabase db) => db.users.createAlias(
    $_aliasNameGenerator(db.fraudReports.farmerId, db.users.id),
  );

  $$UsersTableProcessedTableManager get farmerId {
    final $_column = $_itemColumn<int>('farmer_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_farmerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _dealerIdTable(_$AppDatabase db) => db.users.createAlias(
    $_aliasNameGenerator(db.fraudReports.dealerId, db.users.id),
  );

  $$UsersTableProcessedTableManager get dealerId {
    final $_column = $_itemColumn<int>('dealer_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dealerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TransactionsTable _transactionIdTable(_$AppDatabase db) =>
      db.transactions.createAlias(
        $_aliasNameGenerator(db.fraudReports.transactionId, db.transactions.id),
      );

  $$TransactionsTableProcessedTableManager get transactionId {
    final $_column = $_itemColumn<int>('transaction_id')!;

    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_transactionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FraudReportsTableFilterComposer
    extends Composer<_$AppDatabase, $FraudReportsTable> {
  $$FraudReportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reportedAt => $composableBuilder(
    column: $table.reportedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get farmerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get dealerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dealerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransactionsTableFilterComposer get transactionId {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transactionId,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FraudReportsTableOrderingComposer
    extends Composer<_$AppDatabase, $FraudReportsTable> {
  $$FraudReportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reportedAt => $composableBuilder(
    column: $table.reportedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get farmerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get dealerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dealerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransactionsTableOrderingComposer get transactionId {
    final $$TransactionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transactionId,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableOrderingComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FraudReportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FraudReportsTable> {
  $$FraudReportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get reportedAt => $composableBuilder(
    column: $table.reportedAt,
    builder: (column) => column,
  );

  $$UsersTableAnnotationComposer get farmerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get dealerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dealerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransactionsTableAnnotationComposer get transactionId {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transactionId,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FraudReportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FraudReportsTable,
          FraudReport,
          $$FraudReportsTableFilterComposer,
          $$FraudReportsTableOrderingComposer,
          $$FraudReportsTableAnnotationComposer,
          $$FraudReportsTableCreateCompanionBuilder,
          $$FraudReportsTableUpdateCompanionBuilder,
          (FraudReport, $$FraudReportsTableReferences),
          FraudReport,
          PrefetchHooks Function({
            bool farmerId,
            bool dealerId,
            bool transactionId,
          })
        > {
  $$FraudReportsTableTableManager(_$AppDatabase db, $FraudReportsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$FraudReportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$FraudReportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$FraudReportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> farmerId = const Value.absent(),
                Value<int> dealerId = const Value.absent(),
                Value<int> transactionId = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> reportedAt = const Value.absent(),
              }) => FraudReportsCompanion(
                id: id,
                farmerId: farmerId,
                dealerId: dealerId,
                transactionId: transactionId,
                reason: reason,
                status: status,
                reportedAt: reportedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int farmerId,
                required int dealerId,
                required int transactionId,
                required String reason,
                Value<String> status = const Value.absent(),
                required DateTime reportedAt,
              }) => FraudReportsCompanion.insert(
                id: id,
                farmerId: farmerId,
                dealerId: dealerId,
                transactionId: transactionId,
                reason: reason,
                status: status,
                reportedAt: reportedAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$FraudReportsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            farmerId = false,
            dealerId = false,
            transactionId = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (farmerId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.farmerId,
                            referencedTable: $$FraudReportsTableReferences
                                ._farmerIdTable(db),
                            referencedColumn:
                                $$FraudReportsTableReferences
                                    ._farmerIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (dealerId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.dealerId,
                            referencedTable: $$FraudReportsTableReferences
                                ._dealerIdTable(db),
                            referencedColumn:
                                $$FraudReportsTableReferences
                                    ._dealerIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (transactionId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.transactionId,
                            referencedTable: $$FraudReportsTableReferences
                                ._transactionIdTable(db),
                            referencedColumn:
                                $$FraudReportsTableReferences
                                    ._transactionIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FraudReportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FraudReportsTable,
      FraudReport,
      $$FraudReportsTableFilterComposer,
      $$FraudReportsTableOrderingComposer,
      $$FraudReportsTableAnnotationComposer,
      $$FraudReportsTableCreateCompanionBuilder,
      $$FraudReportsTableUpdateCompanionBuilder,
      (FraudReport, $$FraudReportsTableReferences),
      FraudReport,
      PrefetchHooks Function({bool farmerId, bool dealerId, bool transactionId})
    >;
typedef $$ComplaintsTableCreateCompanionBuilder =
    ComplaintsCompanion Function({
      Value<int> id,
      required int userId,
      required String category,
      required String description,
      Value<String> status,
      required DateTime createdAt,
    });
typedef $$ComplaintsTableUpdateCompanionBuilder =
    ComplaintsCompanion Function({
      Value<int> id,
      Value<int> userId,
      Value<String> category,
      Value<String> description,
      Value<String> status,
      Value<DateTime> createdAt,
    });

final class $$ComplaintsTableReferences
    extends BaseReferences<_$AppDatabase, $ComplaintsTable, Complaint> {
  $$ComplaintsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) => db.users.createAlias(
    $_aliasNameGenerator(db.complaints.userId, db.users.id),
  );

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<int>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ComplaintsTableFilterComposer
    extends Composer<_$AppDatabase, $ComplaintsTable> {
  $$ComplaintsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComplaintsTableOrderingComposer
    extends Composer<_$AppDatabase, $ComplaintsTable> {
  $$ComplaintsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComplaintsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComplaintsTable> {
  $$ComplaintsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ComplaintsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComplaintsTable,
          Complaint,
          $$ComplaintsTableFilterComposer,
          $$ComplaintsTableOrderingComposer,
          $$ComplaintsTableAnnotationComposer,
          $$ComplaintsTableCreateCompanionBuilder,
          $$ComplaintsTableUpdateCompanionBuilder,
          (Complaint, $$ComplaintsTableReferences),
          Complaint,
          PrefetchHooks Function({bool userId})
        > {
  $$ComplaintsTableTableManager(_$AppDatabase db, $ComplaintsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ComplaintsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ComplaintsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ComplaintsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ComplaintsCompanion(
                id: id,
                userId: userId,
                category: category,
                description: description,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int userId,
                required String category,
                required String description,
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
              }) => ComplaintsCompanion.insert(
                id: id,
                userId: userId,
                category: category,
                description: description,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$ComplaintsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({userId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (userId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.userId,
                            referencedTable: $$ComplaintsTableReferences
                                ._userIdTable(db),
                            referencedColumn:
                                $$ComplaintsTableReferences._userIdTable(db).id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ComplaintsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComplaintsTable,
      Complaint,
      $$ComplaintsTableFilterComposer,
      $$ComplaintsTableOrderingComposer,
      $$ComplaintsTableAnnotationComposer,
      $$ComplaintsTableCreateCompanionBuilder,
      $$ComplaintsTableUpdateCompanionBuilder,
      (Complaint, $$ComplaintsTableReferences),
      Complaint,
      PrefetchHooks Function({bool userId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ScannedItemsTableTableManager get scannedItems =>
      $$ScannedItemsTableTableManager(_db, _db.scannedItems);
  $$CachedPricesTableTableManager get cachedPrices =>
      $$CachedPricesTableTableManager(_db, _db.cachedPrices);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$DealerInventoryTableTableManager get dealerInventory =>
      $$DealerInventoryTableTableManager(_db, _db.dealerInventory);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$FraudReportsTableTableManager get fraudReports =>
      $$FraudReportsTableTableManager(_db, _db.fraudReports);
  $$ComplaintsTableTableManager get complaints =>
      $$ComplaintsTableTableManager(_db, _db.complaints);
}
