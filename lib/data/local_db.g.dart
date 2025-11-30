// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_db.dart';

// ignore_for_file: type=lint
class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayOrderMeta = const VerificationMeta(
    'displayOrder',
  );
  @override
  late final GeneratedColumn<int> displayOrder = GeneratedColumn<int>(
    'display_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _budgetLimitMeta = const VerificationMeta(
    'budgetLimit',
  );
  @override
  late final GeneratedColumn<double> budgetLimit = GeneratedColumn<double>(
    'budget_limit',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    name,
    parentId,
    icon,
    type,
    displayOrder,
    budgetLimit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Category> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('display_order')) {
      context.handle(
        _displayOrderMeta,
        displayOrder.isAcceptableOrUnknown(
          data['display_order']!,
          _displayOrderMeta,
        ),
      );
    }
    if (data.containsKey('budget_limit')) {
      context.handle(
        _budgetLimitMeta,
        budgetLimit.isAcceptableOrUnknown(
          data['budget_limit']!,
          _budgetLimitMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      displayOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}display_order'],
      )!,
      budgetLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}budget_limit'],
      ),
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final String uuid;
  final String name;
  final String? parentId;
  final String? icon;
  final String type;
  final int displayOrder;
  final double? budgetLimit;
  const Category({
    required this.uuid,
    required this.name,
    this.parentId,
    this.icon,
    required this.type,
    required this.displayOrder,
    this.budgetLimit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    map['type'] = Variable<String>(type);
    map['display_order'] = Variable<int>(displayOrder);
    if (!nullToAbsent || budgetLimit != null) {
      map['budget_limit'] = Variable<double>(budgetLimit);
    }
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      uuid: Value(uuid),
      name: Value(name),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      type: Value(type),
      displayOrder: Value(displayOrder),
      budgetLimit: budgetLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(budgetLimit),
    );
  }

  factory Category.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      uuid: serializer.fromJson<String>(json['uuid']),
      name: serializer.fromJson<String>(json['name']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      icon: serializer.fromJson<String?>(json['icon']),
      type: serializer.fromJson<String>(json['type']),
      displayOrder: serializer.fromJson<int>(json['displayOrder']),
      budgetLimit: serializer.fromJson<double?>(json['budgetLimit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'name': serializer.toJson<String>(name),
      'parentId': serializer.toJson<String?>(parentId),
      'icon': serializer.toJson<String?>(icon),
      'type': serializer.toJson<String>(type),
      'displayOrder': serializer.toJson<int>(displayOrder),
      'budgetLimit': serializer.toJson<double?>(budgetLimit),
    };
  }

  Category copyWith({
    String? uuid,
    String? name,
    Value<String?> parentId = const Value.absent(),
    Value<String?> icon = const Value.absent(),
    String? type,
    int? displayOrder,
    Value<double?> budgetLimit = const Value.absent(),
  }) => Category(
    uuid: uuid ?? this.uuid,
    name: name ?? this.name,
    parentId: parentId.present ? parentId.value : this.parentId,
    icon: icon.present ? icon.value : this.icon,
    type: type ?? this.type,
    displayOrder: displayOrder ?? this.displayOrder,
    budgetLimit: budgetLimit.present ? budgetLimit.value : this.budgetLimit,
  );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      name: data.name.present ? data.name.value : this.name,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      icon: data.icon.present ? data.icon.value : this.icon,
      type: data.type.present ? data.type.value : this.type,
      displayOrder: data.displayOrder.present
          ? data.displayOrder.value
          : this.displayOrder,
      budgetLimit: data.budgetLimit.present
          ? data.budgetLimit.value
          : this.budgetLimit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('icon: $icon, ')
          ..write('type: $type, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('budgetLimit: $budgetLimit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(uuid, name, parentId, icon, type, displayOrder, budgetLimit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.uuid == this.uuid &&
          other.name == this.name &&
          other.parentId == this.parentId &&
          other.icon == this.icon &&
          other.type == this.type &&
          other.displayOrder == this.displayOrder &&
          other.budgetLimit == this.budgetLimit);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<String> uuid;
  final Value<String> name;
  final Value<String?> parentId;
  final Value<String?> icon;
  final Value<String> type;
  final Value<int> displayOrder;
  final Value<double?> budgetLimit;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.uuid = const Value.absent(),
    this.name = const Value.absent(),
    this.parentId = const Value.absent(),
    this.icon = const Value.absent(),
    this.type = const Value.absent(),
    this.displayOrder = const Value.absent(),
    this.budgetLimit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String uuid,
    required String name,
    this.parentId = const Value.absent(),
    this.icon = const Value.absent(),
    required String type,
    this.displayOrder = const Value.absent(),
    this.budgetLimit = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       name = Value(name),
       type = Value(type);
  static Insertable<Category> custom({
    Expression<String>? uuid,
    Expression<String>? name,
    Expression<String>? parentId,
    Expression<String>? icon,
    Expression<String>? type,
    Expression<int>? displayOrder,
    Expression<double>? budgetLimit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (name != null) 'name': name,
      if (parentId != null) 'parent_id': parentId,
      if (icon != null) 'icon': icon,
      if (type != null) 'type': type,
      if (displayOrder != null) 'display_order': displayOrder,
      if (budgetLimit != null) 'budget_limit': budgetLimit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith({
    Value<String>? uuid,
    Value<String>? name,
    Value<String?>? parentId,
    Value<String?>? icon,
    Value<String>? type,
    Value<int>? displayOrder,
    Value<double?>? budgetLimit,
    Value<int>? rowid,
  }) {
    return CategoriesCompanion(
      uuid: uuid ?? this.uuid,
      name: name ?? this.name,
      parentId: parentId ?? this.parentId,
      icon: icon ?? this.icon,
      type: type ?? this.type,
      displayOrder: displayOrder ?? this.displayOrder,
      budgetLimit: budgetLimit ?? this.budgetLimit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (displayOrder.present) {
      map['display_order'] = Variable<int>(displayOrder.value);
    }
    if (budgetLimit.present) {
      map['budget_limit'] = Variable<double>(budgetLimit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('icon: $icon, ')
          ..write('type: $type, ')
          ..write('displayOrder: $displayOrder, ')
          ..write('budgetLimit: $budgetLimit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccountsTable extends Accounts with TableInfo<$AccountsTable, Account> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  late final GeneratedColumnWithTypeConverter<AccountType, int> accountType =
      GeneratedColumn<int>(
        'account_type',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<AccountType>($AccountsTable.$converteraccountType);
  static const VerificationMeta _balanceMeta = const VerificationMeta(
    'balance',
  );
  @override
  late final GeneratedColumn<double> balance = GeneratedColumn<double>(
    'balance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _creditLimitMeta = const VerificationMeta(
    'creditLimit',
  );
  @override
  late final GeneratedColumn<double> creditLimit = GeneratedColumn<double>(
    'credit_limit',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accountNumberMeta = const VerificationMeta(
    'accountNumber',
  );
  @override
  late final GeneratedColumn<String> accountNumber = GeneratedColumn<String>(
    'account_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bankNameMeta = const VerificationMeta(
    'bankName',
  );
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
    'bank_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cardNetworkMeta = const VerificationMeta(
    'cardNetwork',
  );
  @override
  late final GeneratedColumn<String> cardNetwork = GeneratedColumn<String>(
    'card_network',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expiryDateMeta = const VerificationMeta(
    'expiryDate',
  );
  @override
  late final GeneratedColumn<DateTime> expiryDate = GeneratedColumn<DateTime>(
    'expiry_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isUpiEnabledMeta = const VerificationMeta(
    'isUpiEnabled',
  );
  @override
  late final GeneratedColumn<bool> isUpiEnabled = GeneratedColumn<bool>(
    'is_upi_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_upi_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    name,
    accountType,
    balance,
    creditLimit,
    accountNumber,
    bankName,
    cardNetwork,
    expiryDate,
    isUpiEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Account> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('balance')) {
      context.handle(
        _balanceMeta,
        balance.isAcceptableOrUnknown(data['balance']!, _balanceMeta),
      );
    }
    if (data.containsKey('credit_limit')) {
      context.handle(
        _creditLimitMeta,
        creditLimit.isAcceptableOrUnknown(
          data['credit_limit']!,
          _creditLimitMeta,
        ),
      );
    }
    if (data.containsKey('account_number')) {
      context.handle(
        _accountNumberMeta,
        accountNumber.isAcceptableOrUnknown(
          data['account_number']!,
          _accountNumberMeta,
        ),
      );
    }
    if (data.containsKey('bank_name')) {
      context.handle(
        _bankNameMeta,
        bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta),
      );
    }
    if (data.containsKey('card_network')) {
      context.handle(
        _cardNetworkMeta,
        cardNetwork.isAcceptableOrUnknown(
          data['card_network']!,
          _cardNetworkMeta,
        ),
      );
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
        _expiryDateMeta,
        expiryDate.isAcceptableOrUnknown(data['expiry_date']!, _expiryDateMeta),
      );
    }
    if (data.containsKey('is_upi_enabled')) {
      context.handle(
        _isUpiEnabledMeta,
        isUpiEnabled.isAcceptableOrUnknown(
          data['is_upi_enabled']!,
          _isUpiEnabledMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  Account map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Account(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      accountType: $AccountsTable.$converteraccountType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}account_type'],
        )!,
      ),
      balance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance'],
      )!,
      creditLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_limit'],
      ),
      accountNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_number'],
      ),
      bankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_name'],
      ),
      cardNetwork: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_network'],
      ),
      expiryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiry_date'],
      ),
      isUpiEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_upi_enabled'],
      )!,
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AccountType, int, int> $converteraccountType =
      const EnumIndexConverter<AccountType>(AccountType.values);
}

class Account extends DataClass implements Insertable<Account> {
  final String uuid;
  final String name;
  final AccountType accountType;
  final double balance;
  final double? creditLimit;
  final String? accountNumber;
  final String? bankName;
  final String? cardNetwork;
  final DateTime? expiryDate;
  final bool isUpiEnabled;
  const Account({
    required this.uuid,
    required this.name,
    required this.accountType,
    required this.balance,
    this.creditLimit,
    this.accountNumber,
    this.bankName,
    this.cardNetwork,
    this.expiryDate,
    required this.isUpiEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['name'] = Variable<String>(name);
    {
      map['account_type'] = Variable<int>(
        $AccountsTable.$converteraccountType.toSql(accountType),
      );
    }
    map['balance'] = Variable<double>(balance);
    if (!nullToAbsent || creditLimit != null) {
      map['credit_limit'] = Variable<double>(creditLimit);
    }
    if (!nullToAbsent || accountNumber != null) {
      map['account_number'] = Variable<String>(accountNumber);
    }
    if (!nullToAbsent || bankName != null) {
      map['bank_name'] = Variable<String>(bankName);
    }
    if (!nullToAbsent || cardNetwork != null) {
      map['card_network'] = Variable<String>(cardNetwork);
    }
    if (!nullToAbsent || expiryDate != null) {
      map['expiry_date'] = Variable<DateTime>(expiryDate);
    }
    map['is_upi_enabled'] = Variable<bool>(isUpiEnabled);
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      uuid: Value(uuid),
      name: Value(name),
      accountType: Value(accountType),
      balance: Value(balance),
      creditLimit: creditLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(creditLimit),
      accountNumber: accountNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(accountNumber),
      bankName: bankName == null && nullToAbsent
          ? const Value.absent()
          : Value(bankName),
      cardNetwork: cardNetwork == null && nullToAbsent
          ? const Value.absent()
          : Value(cardNetwork),
      expiryDate: expiryDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expiryDate),
      isUpiEnabled: Value(isUpiEnabled),
    );
  }

  factory Account.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Account(
      uuid: serializer.fromJson<String>(json['uuid']),
      name: serializer.fromJson<String>(json['name']),
      accountType: $AccountsTable.$converteraccountType.fromJson(
        serializer.fromJson<int>(json['accountType']),
      ),
      balance: serializer.fromJson<double>(json['balance']),
      creditLimit: serializer.fromJson<double?>(json['creditLimit']),
      accountNumber: serializer.fromJson<String?>(json['accountNumber']),
      bankName: serializer.fromJson<String?>(json['bankName']),
      cardNetwork: serializer.fromJson<String?>(json['cardNetwork']),
      expiryDate: serializer.fromJson<DateTime?>(json['expiryDate']),
      isUpiEnabled: serializer.fromJson<bool>(json['isUpiEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'name': serializer.toJson<String>(name),
      'accountType': serializer.toJson<int>(
        $AccountsTable.$converteraccountType.toJson(accountType),
      ),
      'balance': serializer.toJson<double>(balance),
      'creditLimit': serializer.toJson<double?>(creditLimit),
      'accountNumber': serializer.toJson<String?>(accountNumber),
      'bankName': serializer.toJson<String?>(bankName),
      'cardNetwork': serializer.toJson<String?>(cardNetwork),
      'expiryDate': serializer.toJson<DateTime?>(expiryDate),
      'isUpiEnabled': serializer.toJson<bool>(isUpiEnabled),
    };
  }

  Account copyWith({
    String? uuid,
    String? name,
    AccountType? accountType,
    double? balance,
    Value<double?> creditLimit = const Value.absent(),
    Value<String?> accountNumber = const Value.absent(),
    Value<String?> bankName = const Value.absent(),
    Value<String?> cardNetwork = const Value.absent(),
    Value<DateTime?> expiryDate = const Value.absent(),
    bool? isUpiEnabled,
  }) => Account(
    uuid: uuid ?? this.uuid,
    name: name ?? this.name,
    accountType: accountType ?? this.accountType,
    balance: balance ?? this.balance,
    creditLimit: creditLimit.present ? creditLimit.value : this.creditLimit,
    accountNumber: accountNumber.present
        ? accountNumber.value
        : this.accountNumber,
    bankName: bankName.present ? bankName.value : this.bankName,
    cardNetwork: cardNetwork.present ? cardNetwork.value : this.cardNetwork,
    expiryDate: expiryDate.present ? expiryDate.value : this.expiryDate,
    isUpiEnabled: isUpiEnabled ?? this.isUpiEnabled,
  );
  Account copyWithCompanion(AccountsCompanion data) {
    return Account(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      name: data.name.present ? data.name.value : this.name,
      accountType: data.accountType.present
          ? data.accountType.value
          : this.accountType,
      balance: data.balance.present ? data.balance.value : this.balance,
      creditLimit: data.creditLimit.present
          ? data.creditLimit.value
          : this.creditLimit,
      accountNumber: data.accountNumber.present
          ? data.accountNumber.value
          : this.accountNumber,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      cardNetwork: data.cardNetwork.present
          ? data.cardNetwork.value
          : this.cardNetwork,
      expiryDate: data.expiryDate.present
          ? data.expiryDate.value
          : this.expiryDate,
      isUpiEnabled: data.isUpiEnabled.present
          ? data.isUpiEnabled.value
          : this.isUpiEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Account(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('accountType: $accountType, ')
          ..write('balance: $balance, ')
          ..write('creditLimit: $creditLimit, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('bankName: $bankName, ')
          ..write('cardNetwork: $cardNetwork, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('isUpiEnabled: $isUpiEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    name,
    accountType,
    balance,
    creditLimit,
    accountNumber,
    bankName,
    cardNetwork,
    expiryDate,
    isUpiEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Account &&
          other.uuid == this.uuid &&
          other.name == this.name &&
          other.accountType == this.accountType &&
          other.balance == this.balance &&
          other.creditLimit == this.creditLimit &&
          other.accountNumber == this.accountNumber &&
          other.bankName == this.bankName &&
          other.cardNetwork == this.cardNetwork &&
          other.expiryDate == this.expiryDate &&
          other.isUpiEnabled == this.isUpiEnabled);
}

class AccountsCompanion extends UpdateCompanion<Account> {
  final Value<String> uuid;
  final Value<String> name;
  final Value<AccountType> accountType;
  final Value<double> balance;
  final Value<double?> creditLimit;
  final Value<String?> accountNumber;
  final Value<String?> bankName;
  final Value<String?> cardNetwork;
  final Value<DateTime?> expiryDate;
  final Value<bool> isUpiEnabled;
  final Value<int> rowid;
  const AccountsCompanion({
    this.uuid = const Value.absent(),
    this.name = const Value.absent(),
    this.accountType = const Value.absent(),
    this.balance = const Value.absent(),
    this.creditLimit = const Value.absent(),
    this.accountNumber = const Value.absent(),
    this.bankName = const Value.absent(),
    this.cardNetwork = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.isUpiEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountsCompanion.insert({
    required String uuid,
    required String name,
    required AccountType accountType,
    this.balance = const Value.absent(),
    this.creditLimit = const Value.absent(),
    this.accountNumber = const Value.absent(),
    this.bankName = const Value.absent(),
    this.cardNetwork = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.isUpiEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       name = Value(name),
       accountType = Value(accountType);
  static Insertable<Account> custom({
    Expression<String>? uuid,
    Expression<String>? name,
    Expression<int>? accountType,
    Expression<double>? balance,
    Expression<double>? creditLimit,
    Expression<String>? accountNumber,
    Expression<String>? bankName,
    Expression<String>? cardNetwork,
    Expression<DateTime>? expiryDate,
    Expression<bool>? isUpiEnabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (name != null) 'name': name,
      if (accountType != null) 'account_type': accountType,
      if (balance != null) 'balance': balance,
      if (creditLimit != null) 'credit_limit': creditLimit,
      if (accountNumber != null) 'account_number': accountNumber,
      if (bankName != null) 'bank_name': bankName,
      if (cardNetwork != null) 'card_network': cardNetwork,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (isUpiEnabled != null) 'is_upi_enabled': isUpiEnabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? name,
    Value<AccountType>? accountType,
    Value<double>? balance,
    Value<double?>? creditLimit,
    Value<String?>? accountNumber,
    Value<String?>? bankName,
    Value<String?>? cardNetwork,
    Value<DateTime?>? expiryDate,
    Value<bool>? isUpiEnabled,
    Value<int>? rowid,
  }) {
    return AccountsCompanion(
      uuid: uuid ?? this.uuid,
      name: name ?? this.name,
      accountType: accountType ?? this.accountType,
      balance: balance ?? this.balance,
      creditLimit: creditLimit ?? this.creditLimit,
      accountNumber: accountNumber ?? this.accountNumber,
      bankName: bankName ?? this.bankName,
      cardNetwork: cardNetwork ?? this.cardNetwork,
      expiryDate: expiryDate ?? this.expiryDate,
      isUpiEnabled: isUpiEnabled ?? this.isUpiEnabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (accountType.present) {
      map['account_type'] = Variable<int>(
        $AccountsTable.$converteraccountType.toSql(accountType.value),
      );
    }
    if (balance.present) {
      map['balance'] = Variable<double>(balance.value);
    }
    if (creditLimit.present) {
      map['credit_limit'] = Variable<double>(creditLimit.value);
    }
    if (accountNumber.present) {
      map['account_number'] = Variable<String>(accountNumber.value);
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (cardNetwork.present) {
      map['card_network'] = Variable<String>(cardNetwork.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<DateTime>(expiryDate.value);
    }
    if (isUpiEnabled.present) {
      map['is_upi_enabled'] = Variable<bool>(isUpiEnabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('accountType: $accountType, ')
          ..write('balance: $balance, ')
          ..write('creditLimit: $creditLimit, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('bankName: $bankName, ')
          ..write('cardNetwork: $cardNetwork, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('isUpiEnabled: $isUpiEnabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InvestmentsTable extends Investments
    with TableInfo<$InvestmentsTable, Investment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvestmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  late final GeneratedColumnWithTypeConverter<InvestmentType, int>
  investmentType = GeneratedColumn<int>(
    'investment_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  ).withConverter<InvestmentType>($InvestmentsTable.$converterinvestmentType);
  static const VerificationMeta _linkedAccountIdMeta = const VerificationMeta(
    'linkedAccountId',
  );
  @override
  late final GeneratedColumn<String> linkedAccountId = GeneratedColumn<String>(
    'linked_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (uuid)',
    ),
  );
  static const VerificationMeta _initialAmountMeta = const VerificationMeta(
    'initialAmount',
  );
  @override
  late final GeneratedColumn<double> initialAmount = GeneratedColumn<double>(
    'initial_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentValueMeta = const VerificationMeta(
    'currentValue',
  );
  @override
  late final GeneratedColumn<double> currentValue = GeneratedColumn<double>(
    'current_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _interestRateMeta = const VerificationMeta(
    'interestRate',
  );
  @override
  late final GeneratedColumn<double> interestRate = GeneratedColumn<double>(
    'interest_rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tenureDaysMeta = const VerificationMeta(
    'tenureDays',
  );
  @override
  late final GeneratedColumn<int> tenureDays = GeneratedColumn<int>(
    'tenure_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSIPMeta = const VerificationMeta('isSIP');
  @override
  late final GeneratedColumn<bool> isSIP = GeneratedColumn<bool>(
    'is_s_i_p',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_s_i_p" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    name,
    investmentType,
    linkedAccountId,
    initialAmount,
    currentValue,
    interestRate,
    tenureDays,
    startDate,
    isSIP,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'investments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Investment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('linked_account_id')) {
      context.handle(
        _linkedAccountIdMeta,
        linkedAccountId.isAcceptableOrUnknown(
          data['linked_account_id']!,
          _linkedAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('initial_amount')) {
      context.handle(
        _initialAmountMeta,
        initialAmount.isAcceptableOrUnknown(
          data['initial_amount']!,
          _initialAmountMeta,
        ),
      );
    }
    if (data.containsKey('current_value')) {
      context.handle(
        _currentValueMeta,
        currentValue.isAcceptableOrUnknown(
          data['current_value']!,
          _currentValueMeta,
        ),
      );
    }
    if (data.containsKey('interest_rate')) {
      context.handle(
        _interestRateMeta,
        interestRate.isAcceptableOrUnknown(
          data['interest_rate']!,
          _interestRateMeta,
        ),
      );
    }
    if (data.containsKey('tenure_days')) {
      context.handle(
        _tenureDaysMeta,
        tenureDays.isAcceptableOrUnknown(data['tenure_days']!, _tenureDaysMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    }
    if (data.containsKey('is_s_i_p')) {
      context.handle(
        _isSIPMeta,
        isSIP.isAcceptableOrUnknown(data['is_s_i_p']!, _isSIPMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  Investment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Investment(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      investmentType: $InvestmentsTable.$converterinvestmentType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}investment_type'],
        )!,
      ),
      linkedAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_account_id'],
      ),
      initialAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}initial_amount'],
      ),
      currentValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_value'],
      ),
      interestRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}interest_rate'],
      ),
      tenureDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tenure_days'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      ),
      isSIP: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_s_i_p'],
      )!,
    );
  }

  @override
  $InvestmentsTable createAlias(String alias) {
    return $InvestmentsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<InvestmentType, int, int> $converterinvestmentType =
      const EnumIndexConverter<InvestmentType>(InvestmentType.values);
}

class Investment extends DataClass implements Insertable<Investment> {
  final String uuid;
  final String name;
  final InvestmentType investmentType;
  final String? linkedAccountId;
  final double? initialAmount;
  final double? currentValue;
  final double? interestRate;
  final int? tenureDays;
  final DateTime? startDate;
  final bool isSIP;
  const Investment({
    required this.uuid,
    required this.name,
    required this.investmentType,
    this.linkedAccountId,
    this.initialAmount,
    this.currentValue,
    this.interestRate,
    this.tenureDays,
    this.startDate,
    required this.isSIP,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['name'] = Variable<String>(name);
    {
      map['investment_type'] = Variable<int>(
        $InvestmentsTable.$converterinvestmentType.toSql(investmentType),
      );
    }
    if (!nullToAbsent || linkedAccountId != null) {
      map['linked_account_id'] = Variable<String>(linkedAccountId);
    }
    if (!nullToAbsent || initialAmount != null) {
      map['initial_amount'] = Variable<double>(initialAmount);
    }
    if (!nullToAbsent || currentValue != null) {
      map['current_value'] = Variable<double>(currentValue);
    }
    if (!nullToAbsent || interestRate != null) {
      map['interest_rate'] = Variable<double>(interestRate);
    }
    if (!nullToAbsent || tenureDays != null) {
      map['tenure_days'] = Variable<int>(tenureDays);
    }
    if (!nullToAbsent || startDate != null) {
      map['start_date'] = Variable<DateTime>(startDate);
    }
    map['is_s_i_p'] = Variable<bool>(isSIP);
    return map;
  }

  InvestmentsCompanion toCompanion(bool nullToAbsent) {
    return InvestmentsCompanion(
      uuid: Value(uuid),
      name: Value(name),
      investmentType: Value(investmentType),
      linkedAccountId: linkedAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedAccountId),
      initialAmount: initialAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(initialAmount),
      currentValue: currentValue == null && nullToAbsent
          ? const Value.absent()
          : Value(currentValue),
      interestRate: interestRate == null && nullToAbsent
          ? const Value.absent()
          : Value(interestRate),
      tenureDays: tenureDays == null && nullToAbsent
          ? const Value.absent()
          : Value(tenureDays),
      startDate: startDate == null && nullToAbsent
          ? const Value.absent()
          : Value(startDate),
      isSIP: Value(isSIP),
    );
  }

  factory Investment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Investment(
      uuid: serializer.fromJson<String>(json['uuid']),
      name: serializer.fromJson<String>(json['name']),
      investmentType: $InvestmentsTable.$converterinvestmentType.fromJson(
        serializer.fromJson<int>(json['investmentType']),
      ),
      linkedAccountId: serializer.fromJson<String?>(json['linkedAccountId']),
      initialAmount: serializer.fromJson<double?>(json['initialAmount']),
      currentValue: serializer.fromJson<double?>(json['currentValue']),
      interestRate: serializer.fromJson<double?>(json['interestRate']),
      tenureDays: serializer.fromJson<int?>(json['tenureDays']),
      startDate: serializer.fromJson<DateTime?>(json['startDate']),
      isSIP: serializer.fromJson<bool>(json['isSIP']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'name': serializer.toJson<String>(name),
      'investmentType': serializer.toJson<int>(
        $InvestmentsTable.$converterinvestmentType.toJson(investmentType),
      ),
      'linkedAccountId': serializer.toJson<String?>(linkedAccountId),
      'initialAmount': serializer.toJson<double?>(initialAmount),
      'currentValue': serializer.toJson<double?>(currentValue),
      'interestRate': serializer.toJson<double?>(interestRate),
      'tenureDays': serializer.toJson<int?>(tenureDays),
      'startDate': serializer.toJson<DateTime?>(startDate),
      'isSIP': serializer.toJson<bool>(isSIP),
    };
  }

  Investment copyWith({
    String? uuid,
    String? name,
    InvestmentType? investmentType,
    Value<String?> linkedAccountId = const Value.absent(),
    Value<double?> initialAmount = const Value.absent(),
    Value<double?> currentValue = const Value.absent(),
    Value<double?> interestRate = const Value.absent(),
    Value<int?> tenureDays = const Value.absent(),
    Value<DateTime?> startDate = const Value.absent(),
    bool? isSIP,
  }) => Investment(
    uuid: uuid ?? this.uuid,
    name: name ?? this.name,
    investmentType: investmentType ?? this.investmentType,
    linkedAccountId: linkedAccountId.present
        ? linkedAccountId.value
        : this.linkedAccountId,
    initialAmount: initialAmount.present
        ? initialAmount.value
        : this.initialAmount,
    currentValue: currentValue.present ? currentValue.value : this.currentValue,
    interestRate: interestRate.present ? interestRate.value : this.interestRate,
    tenureDays: tenureDays.present ? tenureDays.value : this.tenureDays,
    startDate: startDate.present ? startDate.value : this.startDate,
    isSIP: isSIP ?? this.isSIP,
  );
  Investment copyWithCompanion(InvestmentsCompanion data) {
    return Investment(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      name: data.name.present ? data.name.value : this.name,
      investmentType: data.investmentType.present
          ? data.investmentType.value
          : this.investmentType,
      linkedAccountId: data.linkedAccountId.present
          ? data.linkedAccountId.value
          : this.linkedAccountId,
      initialAmount: data.initialAmount.present
          ? data.initialAmount.value
          : this.initialAmount,
      currentValue: data.currentValue.present
          ? data.currentValue.value
          : this.currentValue,
      interestRate: data.interestRate.present
          ? data.interestRate.value
          : this.interestRate,
      tenureDays: data.tenureDays.present
          ? data.tenureDays.value
          : this.tenureDays,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      isSIP: data.isSIP.present ? data.isSIP.value : this.isSIP,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Investment(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('investmentType: $investmentType, ')
          ..write('linkedAccountId: $linkedAccountId, ')
          ..write('initialAmount: $initialAmount, ')
          ..write('currentValue: $currentValue, ')
          ..write('interestRate: $interestRate, ')
          ..write('tenureDays: $tenureDays, ')
          ..write('startDate: $startDate, ')
          ..write('isSIP: $isSIP')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    name,
    investmentType,
    linkedAccountId,
    initialAmount,
    currentValue,
    interestRate,
    tenureDays,
    startDate,
    isSIP,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Investment &&
          other.uuid == this.uuid &&
          other.name == this.name &&
          other.investmentType == this.investmentType &&
          other.linkedAccountId == this.linkedAccountId &&
          other.initialAmount == this.initialAmount &&
          other.currentValue == this.currentValue &&
          other.interestRate == this.interestRate &&
          other.tenureDays == this.tenureDays &&
          other.startDate == this.startDate &&
          other.isSIP == this.isSIP);
}

class InvestmentsCompanion extends UpdateCompanion<Investment> {
  final Value<String> uuid;
  final Value<String> name;
  final Value<InvestmentType> investmentType;
  final Value<String?> linkedAccountId;
  final Value<double?> initialAmount;
  final Value<double?> currentValue;
  final Value<double?> interestRate;
  final Value<int?> tenureDays;
  final Value<DateTime?> startDate;
  final Value<bool> isSIP;
  final Value<int> rowid;
  const InvestmentsCompanion({
    this.uuid = const Value.absent(),
    this.name = const Value.absent(),
    this.investmentType = const Value.absent(),
    this.linkedAccountId = const Value.absent(),
    this.initialAmount = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.interestRate = const Value.absent(),
    this.tenureDays = const Value.absent(),
    this.startDate = const Value.absent(),
    this.isSIP = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InvestmentsCompanion.insert({
    required String uuid,
    required String name,
    required InvestmentType investmentType,
    this.linkedAccountId = const Value.absent(),
    this.initialAmount = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.interestRate = const Value.absent(),
    this.tenureDays = const Value.absent(),
    this.startDate = const Value.absent(),
    this.isSIP = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       name = Value(name),
       investmentType = Value(investmentType);
  static Insertable<Investment> custom({
    Expression<String>? uuid,
    Expression<String>? name,
    Expression<int>? investmentType,
    Expression<String>? linkedAccountId,
    Expression<double>? initialAmount,
    Expression<double>? currentValue,
    Expression<double>? interestRate,
    Expression<int>? tenureDays,
    Expression<DateTime>? startDate,
    Expression<bool>? isSIP,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (name != null) 'name': name,
      if (investmentType != null) 'investment_type': investmentType,
      if (linkedAccountId != null) 'linked_account_id': linkedAccountId,
      if (initialAmount != null) 'initial_amount': initialAmount,
      if (currentValue != null) 'current_value': currentValue,
      if (interestRate != null) 'interest_rate': interestRate,
      if (tenureDays != null) 'tenure_days': tenureDays,
      if (startDate != null) 'start_date': startDate,
      if (isSIP != null) 'is_s_i_p': isSIP,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InvestmentsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? name,
    Value<InvestmentType>? investmentType,
    Value<String?>? linkedAccountId,
    Value<double?>? initialAmount,
    Value<double?>? currentValue,
    Value<double?>? interestRate,
    Value<int?>? tenureDays,
    Value<DateTime?>? startDate,
    Value<bool>? isSIP,
    Value<int>? rowid,
  }) {
    return InvestmentsCompanion(
      uuid: uuid ?? this.uuid,
      name: name ?? this.name,
      investmentType: investmentType ?? this.investmentType,
      linkedAccountId: linkedAccountId ?? this.linkedAccountId,
      initialAmount: initialAmount ?? this.initialAmount,
      currentValue: currentValue ?? this.currentValue,
      interestRate: interestRate ?? this.interestRate,
      tenureDays: tenureDays ?? this.tenureDays,
      startDate: startDate ?? this.startDate,
      isSIP: isSIP ?? this.isSIP,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (investmentType.present) {
      map['investment_type'] = Variable<int>(
        $InvestmentsTable.$converterinvestmentType.toSql(investmentType.value),
      );
    }
    if (linkedAccountId.present) {
      map['linked_account_id'] = Variable<String>(linkedAccountId.value);
    }
    if (initialAmount.present) {
      map['initial_amount'] = Variable<double>(initialAmount.value);
    }
    if (currentValue.present) {
      map['current_value'] = Variable<double>(currentValue.value);
    }
    if (interestRate.present) {
      map['interest_rate'] = Variable<double>(interestRate.value);
    }
    if (tenureDays.present) {
      map['tenure_days'] = Variable<int>(tenureDays.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (isSIP.present) {
      map['is_s_i_p'] = Variable<bool>(isSIP.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvestmentsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('investmentType: $investmentType, ')
          ..write('linkedAccountId: $linkedAccountId, ')
          ..write('initialAmount: $initialAmount, ')
          ..write('currentValue: $currentValue, ')
          ..write('interestRate: $interestRate, ')
          ..write('tenureDays: $tenureDays, ')
          ..write('startDate: $startDate, ')
          ..write('isSIP: $isSIP, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LiabilitiesTable extends Liabilities
    with TableInfo<$LiabilitiesTable, Liability> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LiabilitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  late final GeneratedColumnWithTypeConverter<LiabilityType, int>
  liabilityType = GeneratedColumn<int>(
    'liability_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  ).withConverter<LiabilityType>($LiabilitiesTable.$converterliabilityType);
  static const VerificationMeta _linkedAccountIdMeta = const VerificationMeta(
    'linkedAccountId',
  );
  @override
  late final GeneratedColumn<String> linkedAccountId = GeneratedColumn<String>(
    'linked_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (uuid)',
    ),
  );
  static const VerificationMeta _principalAmountMeta = const VerificationMeta(
    'principalAmount',
  );
  @override
  late final GeneratedColumn<double> principalAmount = GeneratedColumn<double>(
    'principal_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _interestRateMeta = const VerificationMeta(
    'interestRate',
  );
  @override
  late final GeneratedColumn<double> interestRate = GeneratedColumn<double>(
    'interest_rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tenureMonthsMeta = const VerificationMeta(
    'tenureMonths',
  );
  @override
  late final GeneratedColumn<int> tenureMonths = GeneratedColumn<int>(
    'tenure_months',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tenureDaysMeta = const VerificationMeta(
    'tenureDays',
  );
  @override
  late final GeneratedColumn<int> tenureDays = GeneratedColumn<int>(
    'tenure_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emiAmountMeta = const VerificationMeta(
    'emiAmount',
  );
  @override
  late final GeneratedColumn<double> emiAmount = GeneratedColumn<double>(
    'emi_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _processingFeeMeta = const VerificationMeta(
    'processingFee',
  );
  @override
  late final GeneratedColumn<double> processingFee = GeneratedColumn<double>(
    'processing_fee',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gstOnProcessingFeeMeta =
      const VerificationMeta('gstOnProcessingFee');
  @override
  late final GeneratedColumn<double> gstOnProcessingFee =
      GeneratedColumn<double>(
        'gst_on_processing_fee',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _gstOnInterestMeta = const VerificationMeta(
    'gstOnInterest',
  );
  @override
  late final GeneratedColumn<double> gstOnInterest = GeneratedColumn<double>(
    'gst_on_interest',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    name,
    liabilityType,
    linkedAccountId,
    principalAmount,
    interestRate,
    tenureMonths,
    tenureDays,
    emiAmount,
    processingFee,
    gstOnProcessingFee,
    gstOnInterest,
    startDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'liabilities';
  @override
  VerificationContext validateIntegrity(
    Insertable<Liability> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('linked_account_id')) {
      context.handle(
        _linkedAccountIdMeta,
        linkedAccountId.isAcceptableOrUnknown(
          data['linked_account_id']!,
          _linkedAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('principal_amount')) {
      context.handle(
        _principalAmountMeta,
        principalAmount.isAcceptableOrUnknown(
          data['principal_amount']!,
          _principalAmountMeta,
        ),
      );
    }
    if (data.containsKey('interest_rate')) {
      context.handle(
        _interestRateMeta,
        interestRate.isAcceptableOrUnknown(
          data['interest_rate']!,
          _interestRateMeta,
        ),
      );
    }
    if (data.containsKey('tenure_months')) {
      context.handle(
        _tenureMonthsMeta,
        tenureMonths.isAcceptableOrUnknown(
          data['tenure_months']!,
          _tenureMonthsMeta,
        ),
      );
    }
    if (data.containsKey('tenure_days')) {
      context.handle(
        _tenureDaysMeta,
        tenureDays.isAcceptableOrUnknown(data['tenure_days']!, _tenureDaysMeta),
      );
    }
    if (data.containsKey('emi_amount')) {
      context.handle(
        _emiAmountMeta,
        emiAmount.isAcceptableOrUnknown(data['emi_amount']!, _emiAmountMeta),
      );
    }
    if (data.containsKey('processing_fee')) {
      context.handle(
        _processingFeeMeta,
        processingFee.isAcceptableOrUnknown(
          data['processing_fee']!,
          _processingFeeMeta,
        ),
      );
    }
    if (data.containsKey('gst_on_processing_fee')) {
      context.handle(
        _gstOnProcessingFeeMeta,
        gstOnProcessingFee.isAcceptableOrUnknown(
          data['gst_on_processing_fee']!,
          _gstOnProcessingFeeMeta,
        ),
      );
    }
    if (data.containsKey('gst_on_interest')) {
      context.handle(
        _gstOnInterestMeta,
        gstOnInterest.isAcceptableOrUnknown(
          data['gst_on_interest']!,
          _gstOnInterestMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  Liability map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Liability(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      liabilityType: $LiabilitiesTable.$converterliabilityType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}liability_type'],
        )!,
      ),
      linkedAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_account_id'],
      ),
      principalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}principal_amount'],
      ),
      interestRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}interest_rate'],
      ),
      tenureMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tenure_months'],
      ),
      tenureDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tenure_days'],
      ),
      emiAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}emi_amount'],
      ),
      processingFee: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}processing_fee'],
      ),
      gstOnProcessingFee: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gst_on_processing_fee'],
      ),
      gstOnInterest: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gst_on_interest'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      ),
    );
  }

  @override
  $LiabilitiesTable createAlias(String alias) {
    return $LiabilitiesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LiabilityType, int, int> $converterliabilityType =
      const EnumIndexConverter<LiabilityType>(LiabilityType.values);
}

class Liability extends DataClass implements Insertable<Liability> {
  final String uuid;
  final String name;
  final LiabilityType liabilityType;
  final String? linkedAccountId;
  final double? principalAmount;
  final double? interestRate;
  final int? tenureMonths;
  final int? tenureDays;
  final double? emiAmount;
  final double? processingFee;
  final double? gstOnProcessingFee;
  final double? gstOnInterest;
  final DateTime? startDate;
  const Liability({
    required this.uuid,
    required this.name,
    required this.liabilityType,
    this.linkedAccountId,
    this.principalAmount,
    this.interestRate,
    this.tenureMonths,
    this.tenureDays,
    this.emiAmount,
    this.processingFee,
    this.gstOnProcessingFee,
    this.gstOnInterest,
    this.startDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['name'] = Variable<String>(name);
    {
      map['liability_type'] = Variable<int>(
        $LiabilitiesTable.$converterliabilityType.toSql(liabilityType),
      );
    }
    if (!nullToAbsent || linkedAccountId != null) {
      map['linked_account_id'] = Variable<String>(linkedAccountId);
    }
    if (!nullToAbsent || principalAmount != null) {
      map['principal_amount'] = Variable<double>(principalAmount);
    }
    if (!nullToAbsent || interestRate != null) {
      map['interest_rate'] = Variable<double>(interestRate);
    }
    if (!nullToAbsent || tenureMonths != null) {
      map['tenure_months'] = Variable<int>(tenureMonths);
    }
    if (!nullToAbsent || tenureDays != null) {
      map['tenure_days'] = Variable<int>(tenureDays);
    }
    if (!nullToAbsent || emiAmount != null) {
      map['emi_amount'] = Variable<double>(emiAmount);
    }
    if (!nullToAbsent || processingFee != null) {
      map['processing_fee'] = Variable<double>(processingFee);
    }
    if (!nullToAbsent || gstOnProcessingFee != null) {
      map['gst_on_processing_fee'] = Variable<double>(gstOnProcessingFee);
    }
    if (!nullToAbsent || gstOnInterest != null) {
      map['gst_on_interest'] = Variable<double>(gstOnInterest);
    }
    if (!nullToAbsent || startDate != null) {
      map['start_date'] = Variable<DateTime>(startDate);
    }
    return map;
  }

  LiabilitiesCompanion toCompanion(bool nullToAbsent) {
    return LiabilitiesCompanion(
      uuid: Value(uuid),
      name: Value(name),
      liabilityType: Value(liabilityType),
      linkedAccountId: linkedAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedAccountId),
      principalAmount: principalAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(principalAmount),
      interestRate: interestRate == null && nullToAbsent
          ? const Value.absent()
          : Value(interestRate),
      tenureMonths: tenureMonths == null && nullToAbsent
          ? const Value.absent()
          : Value(tenureMonths),
      tenureDays: tenureDays == null && nullToAbsent
          ? const Value.absent()
          : Value(tenureDays),
      emiAmount: emiAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(emiAmount),
      processingFee: processingFee == null && nullToAbsent
          ? const Value.absent()
          : Value(processingFee),
      gstOnProcessingFee: gstOnProcessingFee == null && nullToAbsent
          ? const Value.absent()
          : Value(gstOnProcessingFee),
      gstOnInterest: gstOnInterest == null && nullToAbsent
          ? const Value.absent()
          : Value(gstOnInterest),
      startDate: startDate == null && nullToAbsent
          ? const Value.absent()
          : Value(startDate),
    );
  }

  factory Liability.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Liability(
      uuid: serializer.fromJson<String>(json['uuid']),
      name: serializer.fromJson<String>(json['name']),
      liabilityType: $LiabilitiesTable.$converterliabilityType.fromJson(
        serializer.fromJson<int>(json['liabilityType']),
      ),
      linkedAccountId: serializer.fromJson<String?>(json['linkedAccountId']),
      principalAmount: serializer.fromJson<double?>(json['principalAmount']),
      interestRate: serializer.fromJson<double?>(json['interestRate']),
      tenureMonths: serializer.fromJson<int?>(json['tenureMonths']),
      tenureDays: serializer.fromJson<int?>(json['tenureDays']),
      emiAmount: serializer.fromJson<double?>(json['emiAmount']),
      processingFee: serializer.fromJson<double?>(json['processingFee']),
      gstOnProcessingFee: serializer.fromJson<double?>(
        json['gstOnProcessingFee'],
      ),
      gstOnInterest: serializer.fromJson<double?>(json['gstOnInterest']),
      startDate: serializer.fromJson<DateTime?>(json['startDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'name': serializer.toJson<String>(name),
      'liabilityType': serializer.toJson<int>(
        $LiabilitiesTable.$converterliabilityType.toJson(liabilityType),
      ),
      'linkedAccountId': serializer.toJson<String?>(linkedAccountId),
      'principalAmount': serializer.toJson<double?>(principalAmount),
      'interestRate': serializer.toJson<double?>(interestRate),
      'tenureMonths': serializer.toJson<int?>(tenureMonths),
      'tenureDays': serializer.toJson<int?>(tenureDays),
      'emiAmount': serializer.toJson<double?>(emiAmount),
      'processingFee': serializer.toJson<double?>(processingFee),
      'gstOnProcessingFee': serializer.toJson<double?>(gstOnProcessingFee),
      'gstOnInterest': serializer.toJson<double?>(gstOnInterest),
      'startDate': serializer.toJson<DateTime?>(startDate),
    };
  }

  Liability copyWith({
    String? uuid,
    String? name,
    LiabilityType? liabilityType,
    Value<String?> linkedAccountId = const Value.absent(),
    Value<double?> principalAmount = const Value.absent(),
    Value<double?> interestRate = const Value.absent(),
    Value<int?> tenureMonths = const Value.absent(),
    Value<int?> tenureDays = const Value.absent(),
    Value<double?> emiAmount = const Value.absent(),
    Value<double?> processingFee = const Value.absent(),
    Value<double?> gstOnProcessingFee = const Value.absent(),
    Value<double?> gstOnInterest = const Value.absent(),
    Value<DateTime?> startDate = const Value.absent(),
  }) => Liability(
    uuid: uuid ?? this.uuid,
    name: name ?? this.name,
    liabilityType: liabilityType ?? this.liabilityType,
    linkedAccountId: linkedAccountId.present
        ? linkedAccountId.value
        : this.linkedAccountId,
    principalAmount: principalAmount.present
        ? principalAmount.value
        : this.principalAmount,
    interestRate: interestRate.present ? interestRate.value : this.interestRate,
    tenureMonths: tenureMonths.present ? tenureMonths.value : this.tenureMonths,
    tenureDays: tenureDays.present ? tenureDays.value : this.tenureDays,
    emiAmount: emiAmount.present ? emiAmount.value : this.emiAmount,
    processingFee: processingFee.present
        ? processingFee.value
        : this.processingFee,
    gstOnProcessingFee: gstOnProcessingFee.present
        ? gstOnProcessingFee.value
        : this.gstOnProcessingFee,
    gstOnInterest: gstOnInterest.present
        ? gstOnInterest.value
        : this.gstOnInterest,
    startDate: startDate.present ? startDate.value : this.startDate,
  );
  Liability copyWithCompanion(LiabilitiesCompanion data) {
    return Liability(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      name: data.name.present ? data.name.value : this.name,
      liabilityType: data.liabilityType.present
          ? data.liabilityType.value
          : this.liabilityType,
      linkedAccountId: data.linkedAccountId.present
          ? data.linkedAccountId.value
          : this.linkedAccountId,
      principalAmount: data.principalAmount.present
          ? data.principalAmount.value
          : this.principalAmount,
      interestRate: data.interestRate.present
          ? data.interestRate.value
          : this.interestRate,
      tenureMonths: data.tenureMonths.present
          ? data.tenureMonths.value
          : this.tenureMonths,
      tenureDays: data.tenureDays.present
          ? data.tenureDays.value
          : this.tenureDays,
      emiAmount: data.emiAmount.present ? data.emiAmount.value : this.emiAmount,
      processingFee: data.processingFee.present
          ? data.processingFee.value
          : this.processingFee,
      gstOnProcessingFee: data.gstOnProcessingFee.present
          ? data.gstOnProcessingFee.value
          : this.gstOnProcessingFee,
      gstOnInterest: data.gstOnInterest.present
          ? data.gstOnInterest.value
          : this.gstOnInterest,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Liability(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('liabilityType: $liabilityType, ')
          ..write('linkedAccountId: $linkedAccountId, ')
          ..write('principalAmount: $principalAmount, ')
          ..write('interestRate: $interestRate, ')
          ..write('tenureMonths: $tenureMonths, ')
          ..write('tenureDays: $tenureDays, ')
          ..write('emiAmount: $emiAmount, ')
          ..write('processingFee: $processingFee, ')
          ..write('gstOnProcessingFee: $gstOnProcessingFee, ')
          ..write('gstOnInterest: $gstOnInterest, ')
          ..write('startDate: $startDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    name,
    liabilityType,
    linkedAccountId,
    principalAmount,
    interestRate,
    tenureMonths,
    tenureDays,
    emiAmount,
    processingFee,
    gstOnProcessingFee,
    gstOnInterest,
    startDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Liability &&
          other.uuid == this.uuid &&
          other.name == this.name &&
          other.liabilityType == this.liabilityType &&
          other.linkedAccountId == this.linkedAccountId &&
          other.principalAmount == this.principalAmount &&
          other.interestRate == this.interestRate &&
          other.tenureMonths == this.tenureMonths &&
          other.tenureDays == this.tenureDays &&
          other.emiAmount == this.emiAmount &&
          other.processingFee == this.processingFee &&
          other.gstOnProcessingFee == this.gstOnProcessingFee &&
          other.gstOnInterest == this.gstOnInterest &&
          other.startDate == this.startDate);
}

class LiabilitiesCompanion extends UpdateCompanion<Liability> {
  final Value<String> uuid;
  final Value<String> name;
  final Value<LiabilityType> liabilityType;
  final Value<String?> linkedAccountId;
  final Value<double?> principalAmount;
  final Value<double?> interestRate;
  final Value<int?> tenureMonths;
  final Value<int?> tenureDays;
  final Value<double?> emiAmount;
  final Value<double?> processingFee;
  final Value<double?> gstOnProcessingFee;
  final Value<double?> gstOnInterest;
  final Value<DateTime?> startDate;
  final Value<int> rowid;
  const LiabilitiesCompanion({
    this.uuid = const Value.absent(),
    this.name = const Value.absent(),
    this.liabilityType = const Value.absent(),
    this.linkedAccountId = const Value.absent(),
    this.principalAmount = const Value.absent(),
    this.interestRate = const Value.absent(),
    this.tenureMonths = const Value.absent(),
    this.tenureDays = const Value.absent(),
    this.emiAmount = const Value.absent(),
    this.processingFee = const Value.absent(),
    this.gstOnProcessingFee = const Value.absent(),
    this.gstOnInterest = const Value.absent(),
    this.startDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LiabilitiesCompanion.insert({
    required String uuid,
    required String name,
    required LiabilityType liabilityType,
    this.linkedAccountId = const Value.absent(),
    this.principalAmount = const Value.absent(),
    this.interestRate = const Value.absent(),
    this.tenureMonths = const Value.absent(),
    this.tenureDays = const Value.absent(),
    this.emiAmount = const Value.absent(),
    this.processingFee = const Value.absent(),
    this.gstOnProcessingFee = const Value.absent(),
    this.gstOnInterest = const Value.absent(),
    this.startDate = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       name = Value(name),
       liabilityType = Value(liabilityType);
  static Insertable<Liability> custom({
    Expression<String>? uuid,
    Expression<String>? name,
    Expression<int>? liabilityType,
    Expression<String>? linkedAccountId,
    Expression<double>? principalAmount,
    Expression<double>? interestRate,
    Expression<int>? tenureMonths,
    Expression<int>? tenureDays,
    Expression<double>? emiAmount,
    Expression<double>? processingFee,
    Expression<double>? gstOnProcessingFee,
    Expression<double>? gstOnInterest,
    Expression<DateTime>? startDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (name != null) 'name': name,
      if (liabilityType != null) 'liability_type': liabilityType,
      if (linkedAccountId != null) 'linked_account_id': linkedAccountId,
      if (principalAmount != null) 'principal_amount': principalAmount,
      if (interestRate != null) 'interest_rate': interestRate,
      if (tenureMonths != null) 'tenure_months': tenureMonths,
      if (tenureDays != null) 'tenure_days': tenureDays,
      if (emiAmount != null) 'emi_amount': emiAmount,
      if (processingFee != null) 'processing_fee': processingFee,
      if (gstOnProcessingFee != null)
        'gst_on_processing_fee': gstOnProcessingFee,
      if (gstOnInterest != null) 'gst_on_interest': gstOnInterest,
      if (startDate != null) 'start_date': startDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LiabilitiesCompanion copyWith({
    Value<String>? uuid,
    Value<String>? name,
    Value<LiabilityType>? liabilityType,
    Value<String?>? linkedAccountId,
    Value<double?>? principalAmount,
    Value<double?>? interestRate,
    Value<int?>? tenureMonths,
    Value<int?>? tenureDays,
    Value<double?>? emiAmount,
    Value<double?>? processingFee,
    Value<double?>? gstOnProcessingFee,
    Value<double?>? gstOnInterest,
    Value<DateTime?>? startDate,
    Value<int>? rowid,
  }) {
    return LiabilitiesCompanion(
      uuid: uuid ?? this.uuid,
      name: name ?? this.name,
      liabilityType: liabilityType ?? this.liabilityType,
      linkedAccountId: linkedAccountId ?? this.linkedAccountId,
      principalAmount: principalAmount ?? this.principalAmount,
      interestRate: interestRate ?? this.interestRate,
      tenureMonths: tenureMonths ?? this.tenureMonths,
      tenureDays: tenureDays ?? this.tenureDays,
      emiAmount: emiAmount ?? this.emiAmount,
      processingFee: processingFee ?? this.processingFee,
      gstOnProcessingFee: gstOnProcessingFee ?? this.gstOnProcessingFee,
      gstOnInterest: gstOnInterest ?? this.gstOnInterest,
      startDate: startDate ?? this.startDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (liabilityType.present) {
      map['liability_type'] = Variable<int>(
        $LiabilitiesTable.$converterliabilityType.toSql(liabilityType.value),
      );
    }
    if (linkedAccountId.present) {
      map['linked_account_id'] = Variable<String>(linkedAccountId.value);
    }
    if (principalAmount.present) {
      map['principal_amount'] = Variable<double>(principalAmount.value);
    }
    if (interestRate.present) {
      map['interest_rate'] = Variable<double>(interestRate.value);
    }
    if (tenureMonths.present) {
      map['tenure_months'] = Variable<int>(tenureMonths.value);
    }
    if (tenureDays.present) {
      map['tenure_days'] = Variable<int>(tenureDays.value);
    }
    if (emiAmount.present) {
      map['emi_amount'] = Variable<double>(emiAmount.value);
    }
    if (processingFee.present) {
      map['processing_fee'] = Variable<double>(processingFee.value);
    }
    if (gstOnProcessingFee.present) {
      map['gst_on_processing_fee'] = Variable<double>(gstOnProcessingFee.value);
    }
    if (gstOnInterest.present) {
      map['gst_on_interest'] = Variable<double>(gstOnInterest.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LiabilitiesCompanion(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('liabilityType: $liabilityType, ')
          ..write('linkedAccountId: $linkedAccountId, ')
          ..write('principalAmount: $principalAmount, ')
          ..write('interestRate: $interestRate, ')
          ..write('tenureMonths: $tenureMonths, ')
          ..write('tenureDays: $tenureDays, ')
          ..write('emiAmount: $emiAmount, ')
          ..write('processingFee: $processingFee, ')
          ..write('gstOnProcessingFee: $gstOnProcessingFee, ')
          ..write('gstOnInterest: $gstOnInterest, ')
          ..write('startDate: $startDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentAppsTable extends PaymentApps
    with TableInfo<$PaymentAppsTable, PaymentApp> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentAppsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [uuid, name, icon];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_apps';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaymentApp> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  PaymentApp map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentApp(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
    );
  }

  @override
  $PaymentAppsTable createAlias(String alias) {
    return $PaymentAppsTable(attachedDatabase, alias);
  }
}

class PaymentApp extends DataClass implements Insertable<PaymentApp> {
  final String uuid;
  final String name;
  final String? icon;
  const PaymentApp({required this.uuid, required this.name, this.icon});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    return map;
  }

  PaymentAppsCompanion toCompanion(bool nullToAbsent) {
    return PaymentAppsCompanion(
      uuid: Value(uuid),
      name: Value(name),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
    );
  }

  factory PaymentApp.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentApp(
      uuid: serializer.fromJson<String>(json['uuid']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String?>(json['icon']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String?>(icon),
    };
  }

  PaymentApp copyWith({
    String? uuid,
    String? name,
    Value<String?> icon = const Value.absent(),
  }) => PaymentApp(
    uuid: uuid ?? this.uuid,
    name: name ?? this.name,
    icon: icon.present ? icon.value : this.icon,
  );
  PaymentApp copyWithCompanion(PaymentAppsCompanion data) {
    return PaymentApp(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentApp(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('icon: $icon')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uuid, name, icon);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentApp &&
          other.uuid == this.uuid &&
          other.name == this.name &&
          other.icon == this.icon);
}

class PaymentAppsCompanion extends UpdateCompanion<PaymentApp> {
  final Value<String> uuid;
  final Value<String> name;
  final Value<String?> icon;
  final Value<int> rowid;
  const PaymentAppsCompanion({
    this.uuid = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentAppsCompanion.insert({
    required String uuid,
    required String name,
    this.icon = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       name = Value(name);
  static Insertable<PaymentApp> custom({
    Expression<String>? uuid,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentAppsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? name,
    Value<String?>? icon,
    Value<int>? rowid,
  }) {
    return PaymentAppsCompanion(
      uuid: uuid ?? this.uuid,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentAppsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PartiesTable extends Parties with TableInfo<$PartiesTable, Party> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PartiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  @override
  List<GeneratedColumn> get $columns => [uuid, name, phone, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'parties';
  @override
  VerificationContext validateIntegrity(
    Insertable<Party> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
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
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  Party map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Party(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
    );
  }

  @override
  $PartiesTable createAlias(String alias) {
    return $PartiesTable(attachedDatabase, alias);
  }
}

class Party extends DataClass implements Insertable<Party> {
  final String uuid;
  final String name;
  final String? phone;
  final String source;
  const Party({
    required this.uuid,
    required this.name,
    this.phone,
    required this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    map['source'] = Variable<String>(source);
    return map;
  }

  PartiesCompanion toCompanion(bool nullToAbsent) {
    return PartiesCompanion(
      uuid: Value(uuid),
      name: Value(name),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      source: Value(source),
    );
  }

  factory Party.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Party(
      uuid: serializer.fromJson<String>(json['uuid']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String?>(json['phone']),
      source: serializer.fromJson<String>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String?>(phone),
      'source': serializer.toJson<String>(source),
    };
  }

  Party copyWith({
    String? uuid,
    String? name,
    Value<String?> phone = const Value.absent(),
    String? source,
  }) => Party(
    uuid: uuid ?? this.uuid,
    name: name ?? this.name,
    phone: phone.present ? phone.value : this.phone,
    source: source ?? this.source,
  );
  Party copyWithCompanion(PartiesCompanion data) {
    return Party(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Party(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uuid, name, phone, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Party &&
          other.uuid == this.uuid &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.source == this.source);
}

class PartiesCompanion extends UpdateCompanion<Party> {
  final Value<String> uuid;
  final Value<String> name;
  final Value<String?> phone;
  final Value<String> source;
  final Value<int> rowid;
  const PartiesCompanion({
    this.uuid = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PartiesCompanion.insert({
    required String uuid,
    required String name,
    this.phone = const Value.absent(),
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       name = Value(name);
  static Insertable<Party> custom({
    Expression<String>? uuid,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? source,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (source != null) 'source': source,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PartiesCompanion copyWith({
    Value<String>? uuid,
    Value<String>? name,
    Value<String?>? phone,
    Value<String>? source,
    Value<int>? rowid,
  }) {
    return PartiesCompanion(
      uuid: uuid ?? this.uuid,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      source: source ?? this.source,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PartiesCompanion(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('source: $source, ')
          ..write('rowid: $rowid')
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
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (uuid)',
    ),
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (uuid)',
    ),
  );
  static const VerificationMeta _paymentAppIdMeta = const VerificationMeta(
    'paymentAppId',
  );
  @override
  late final GeneratedColumn<String> paymentAppId = GeneratedColumn<String>(
    'payment_app_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES payment_apps (uuid)',
    ),
  );
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<String> partyId = GeneratedColumn<String>(
    'party_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES parties (uuid)',
    ),
  );
  static const VerificationMeta _paymentDetailsMeta = const VerificationMeta(
    'paymentDetails',
  );
  @override
  late final GeneratedColumn<String> paymentDetails = GeneratedColumn<String>(
    'payment_details',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _beneficiaryDetailsMeta =
      const VerificationMeta('beneficiaryDetails');
  @override
  late final GeneratedColumn<String> beneficiaryDetails =
      GeneratedColumn<String>(
        'beneficiary_details',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isRecurringMeta = const VerificationMeta(
    'isRecurring',
  );
  @override
  late final GeneratedColumn<bool> isRecurring = GeneratedColumn<bool>(
    'is_recurring',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_recurring" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _payeeMeta = const VerificationMeta('payee');
  @override
  late final GeneratedColumn<String> payee = GeneratedColumn<String>(
    'payee',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextDueDateMeta = const VerificationMeta(
    'nextDueDate',
  );
  @override
  late final GeneratedColumn<DateTime> nextDueDate = GeneratedColumn<DateTime>(
    'next_due_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderEnabledMeta = const VerificationMeta(
    'reminderEnabled',
  );
  @override
  late final GeneratedColumn<bool> reminderEnabled = GeneratedColumn<bool>(
    'reminder_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminder_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reminderTimeMeta = const VerificationMeta(
    'reminderTime',
  );
  @override
  late final GeneratedColumn<String> reminderTime = GeneratedColumn<String>(
    'reminder_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('success'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    amount,
    type,
    description,
    timestamp,
    categoryId,
    accountId,
    paymentAppId,
    partyId,
    paymentDetails,
    beneficiaryDetails,
    isRecurring,
    payee,
    frequency,
    nextDueDate,
    reminderEnabled,
    reminderTime,
    status,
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
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('payment_app_id')) {
      context.handle(
        _paymentAppIdMeta,
        paymentAppId.isAcceptableOrUnknown(
          data['payment_app_id']!,
          _paymentAppIdMeta,
        ),
      );
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    }
    if (data.containsKey('payment_details')) {
      context.handle(
        _paymentDetailsMeta,
        paymentDetails.isAcceptableOrUnknown(
          data['payment_details']!,
          _paymentDetailsMeta,
        ),
      );
    }
    if (data.containsKey('beneficiary_details')) {
      context.handle(
        _beneficiaryDetailsMeta,
        beneficiaryDetails.isAcceptableOrUnknown(
          data['beneficiary_details']!,
          _beneficiaryDetailsMeta,
        ),
      );
    }
    if (data.containsKey('is_recurring')) {
      context.handle(
        _isRecurringMeta,
        isRecurring.isAcceptableOrUnknown(
          data['is_recurring']!,
          _isRecurringMeta,
        ),
      );
    }
    if (data.containsKey('payee')) {
      context.handle(
        _payeeMeta,
        payee.isAcceptableOrUnknown(data['payee']!, _payeeMeta),
      );
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    }
    if (data.containsKey('next_due_date')) {
      context.handle(
        _nextDueDateMeta,
        nextDueDate.isAcceptableOrUnknown(
          data['next_due_date']!,
          _nextDueDateMeta,
        ),
      );
    }
    if (data.containsKey('reminder_enabled')) {
      context.handle(
        _reminderEnabledMeta,
        reminderEnabled.isAcceptableOrUnknown(
          data['reminder_enabled']!,
          _reminderEnabledMeta,
        ),
      );
    }
    if (data.containsKey('reminder_time')) {
      context.handle(
        _reminderTimeMeta,
        reminderTime.isAcceptableOrUnknown(
          data['reminder_time']!,
          _reminderTimeMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      paymentAppId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_app_id'],
      ),
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}party_id'],
      ),
      paymentDetails: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_details'],
      ),
      beneficiaryDetails: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}beneficiary_details'],
      ),
      isRecurring: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_recurring'],
      )!,
      payee: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payee'],
      ),
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      ),
      nextDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_due_date'],
      ),
      reminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminder_enabled'],
      )!,
      reminderTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_time'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final String uuid;
  final double amount;
  final String type;
  final String? description;
  final DateTime timestamp;
  final String categoryId;
  final String accountId;
  final String? paymentAppId;
  final String? partyId;
  final String? paymentDetails;
  final String? beneficiaryDetails;
  final bool isRecurring;
  final String? payee;
  final String? frequency;
  final DateTime? nextDueDate;
  final bool reminderEnabled;
  final String? reminderTime;
  final String status;
  const Transaction({
    required this.uuid,
    required this.amount,
    required this.type,
    this.description,
    required this.timestamp,
    required this.categoryId,
    required this.accountId,
    this.paymentAppId,
    this.partyId,
    this.paymentDetails,
    this.beneficiaryDetails,
    required this.isRecurring,
    this.payee,
    this.frequency,
    this.nextDueDate,
    required this.reminderEnabled,
    this.reminderTime,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['amount'] = Variable<double>(amount);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['category_id'] = Variable<String>(categoryId);
    map['account_id'] = Variable<String>(accountId);
    if (!nullToAbsent || paymentAppId != null) {
      map['payment_app_id'] = Variable<String>(paymentAppId);
    }
    if (!nullToAbsent || partyId != null) {
      map['party_id'] = Variable<String>(partyId);
    }
    if (!nullToAbsent || paymentDetails != null) {
      map['payment_details'] = Variable<String>(paymentDetails);
    }
    if (!nullToAbsent || beneficiaryDetails != null) {
      map['beneficiary_details'] = Variable<String>(beneficiaryDetails);
    }
    map['is_recurring'] = Variable<bool>(isRecurring);
    if (!nullToAbsent || payee != null) {
      map['payee'] = Variable<String>(payee);
    }
    if (!nullToAbsent || frequency != null) {
      map['frequency'] = Variable<String>(frequency);
    }
    if (!nullToAbsent || nextDueDate != null) {
      map['next_due_date'] = Variable<DateTime>(nextDueDate);
    }
    map['reminder_enabled'] = Variable<bool>(reminderEnabled);
    if (!nullToAbsent || reminderTime != null) {
      map['reminder_time'] = Variable<String>(reminderTime);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      uuid: Value(uuid),
      amount: Value(amount),
      type: Value(type),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      timestamp: Value(timestamp),
      categoryId: Value(categoryId),
      accountId: Value(accountId),
      paymentAppId: paymentAppId == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentAppId),
      partyId: partyId == null && nullToAbsent
          ? const Value.absent()
          : Value(partyId),
      paymentDetails: paymentDetails == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentDetails),
      beneficiaryDetails: beneficiaryDetails == null && nullToAbsent
          ? const Value.absent()
          : Value(beneficiaryDetails),
      isRecurring: Value(isRecurring),
      payee: payee == null && nullToAbsent
          ? const Value.absent()
          : Value(payee),
      frequency: frequency == null && nullToAbsent
          ? const Value.absent()
          : Value(frequency),
      nextDueDate: nextDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(nextDueDate),
      reminderEnabled: Value(reminderEnabled),
      reminderTime: reminderTime == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderTime),
      status: Value(status),
    );
  }

  factory Transaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      uuid: serializer.fromJson<String>(json['uuid']),
      amount: serializer.fromJson<double>(json['amount']),
      type: serializer.fromJson<String>(json['type']),
      description: serializer.fromJson<String?>(json['description']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      accountId: serializer.fromJson<String>(json['accountId']),
      paymentAppId: serializer.fromJson<String?>(json['paymentAppId']),
      partyId: serializer.fromJson<String?>(json['partyId']),
      paymentDetails: serializer.fromJson<String?>(json['paymentDetails']),
      beneficiaryDetails: serializer.fromJson<String?>(
        json['beneficiaryDetails'],
      ),
      isRecurring: serializer.fromJson<bool>(json['isRecurring']),
      payee: serializer.fromJson<String?>(json['payee']),
      frequency: serializer.fromJson<String?>(json['frequency']),
      nextDueDate: serializer.fromJson<DateTime?>(json['nextDueDate']),
      reminderEnabled: serializer.fromJson<bool>(json['reminderEnabled']),
      reminderTime: serializer.fromJson<String?>(json['reminderTime']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'amount': serializer.toJson<double>(amount),
      'type': serializer.toJson<String>(type),
      'description': serializer.toJson<String?>(description),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'categoryId': serializer.toJson<String>(categoryId),
      'accountId': serializer.toJson<String>(accountId),
      'paymentAppId': serializer.toJson<String?>(paymentAppId),
      'partyId': serializer.toJson<String?>(partyId),
      'paymentDetails': serializer.toJson<String?>(paymentDetails),
      'beneficiaryDetails': serializer.toJson<String?>(beneficiaryDetails),
      'isRecurring': serializer.toJson<bool>(isRecurring),
      'payee': serializer.toJson<String?>(payee),
      'frequency': serializer.toJson<String?>(frequency),
      'nextDueDate': serializer.toJson<DateTime?>(nextDueDate),
      'reminderEnabled': serializer.toJson<bool>(reminderEnabled),
      'reminderTime': serializer.toJson<String?>(reminderTime),
      'status': serializer.toJson<String>(status),
    };
  }

  Transaction copyWith({
    String? uuid,
    double? amount,
    String? type,
    Value<String?> description = const Value.absent(),
    DateTime? timestamp,
    String? categoryId,
    String? accountId,
    Value<String?> paymentAppId = const Value.absent(),
    Value<String?> partyId = const Value.absent(),
    Value<String?> paymentDetails = const Value.absent(),
    Value<String?> beneficiaryDetails = const Value.absent(),
    bool? isRecurring,
    Value<String?> payee = const Value.absent(),
    Value<String?> frequency = const Value.absent(),
    Value<DateTime?> nextDueDate = const Value.absent(),
    bool? reminderEnabled,
    Value<String?> reminderTime = const Value.absent(),
    String? status,
  }) => Transaction(
    uuid: uuid ?? this.uuid,
    amount: amount ?? this.amount,
    type: type ?? this.type,
    description: description.present ? description.value : this.description,
    timestamp: timestamp ?? this.timestamp,
    categoryId: categoryId ?? this.categoryId,
    accountId: accountId ?? this.accountId,
    paymentAppId: paymentAppId.present ? paymentAppId.value : this.paymentAppId,
    partyId: partyId.present ? partyId.value : this.partyId,
    paymentDetails: paymentDetails.present
        ? paymentDetails.value
        : this.paymentDetails,
    beneficiaryDetails: beneficiaryDetails.present
        ? beneficiaryDetails.value
        : this.beneficiaryDetails,
    isRecurring: isRecurring ?? this.isRecurring,
    payee: payee.present ? payee.value : this.payee,
    frequency: frequency.present ? frequency.value : this.frequency,
    nextDueDate: nextDueDate.present ? nextDueDate.value : this.nextDueDate,
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    reminderTime: reminderTime.present ? reminderTime.value : this.reminderTime,
    status: status ?? this.status,
  );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      amount: data.amount.present ? data.amount.value : this.amount,
      type: data.type.present ? data.type.value : this.type,
      description: data.description.present
          ? data.description.value
          : this.description,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      paymentAppId: data.paymentAppId.present
          ? data.paymentAppId.value
          : this.paymentAppId,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      paymentDetails: data.paymentDetails.present
          ? data.paymentDetails.value
          : this.paymentDetails,
      beneficiaryDetails: data.beneficiaryDetails.present
          ? data.beneficiaryDetails.value
          : this.beneficiaryDetails,
      isRecurring: data.isRecurring.present
          ? data.isRecurring.value
          : this.isRecurring,
      payee: data.payee.present ? data.payee.value : this.payee,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      nextDueDate: data.nextDueDate.present
          ? data.nextDueDate.value
          : this.nextDueDate,
      reminderEnabled: data.reminderEnabled.present
          ? data.reminderEnabled.value
          : this.reminderEnabled,
      reminderTime: data.reminderTime.present
          ? data.reminderTime.value
          : this.reminderTime,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('uuid: $uuid, ')
          ..write('amount: $amount, ')
          ..write('type: $type, ')
          ..write('description: $description, ')
          ..write('timestamp: $timestamp, ')
          ..write('categoryId: $categoryId, ')
          ..write('accountId: $accountId, ')
          ..write('paymentAppId: $paymentAppId, ')
          ..write('partyId: $partyId, ')
          ..write('paymentDetails: $paymentDetails, ')
          ..write('beneficiaryDetails: $beneficiaryDetails, ')
          ..write('isRecurring: $isRecurring, ')
          ..write('payee: $payee, ')
          ..write('frequency: $frequency, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    amount,
    type,
    description,
    timestamp,
    categoryId,
    accountId,
    paymentAppId,
    partyId,
    paymentDetails,
    beneficiaryDetails,
    isRecurring,
    payee,
    frequency,
    nextDueDate,
    reminderEnabled,
    reminderTime,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.uuid == this.uuid &&
          other.amount == this.amount &&
          other.type == this.type &&
          other.description == this.description &&
          other.timestamp == this.timestamp &&
          other.categoryId == this.categoryId &&
          other.accountId == this.accountId &&
          other.paymentAppId == this.paymentAppId &&
          other.partyId == this.partyId &&
          other.paymentDetails == this.paymentDetails &&
          other.beneficiaryDetails == this.beneficiaryDetails &&
          other.isRecurring == this.isRecurring &&
          other.payee == this.payee &&
          other.frequency == this.frequency &&
          other.nextDueDate == this.nextDueDate &&
          other.reminderEnabled == this.reminderEnabled &&
          other.reminderTime == this.reminderTime &&
          other.status == this.status);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<String> uuid;
  final Value<double> amount;
  final Value<String> type;
  final Value<String?> description;
  final Value<DateTime> timestamp;
  final Value<String> categoryId;
  final Value<String> accountId;
  final Value<String?> paymentAppId;
  final Value<String?> partyId;
  final Value<String?> paymentDetails;
  final Value<String?> beneficiaryDetails;
  final Value<bool> isRecurring;
  final Value<String?> payee;
  final Value<String?> frequency;
  final Value<DateTime?> nextDueDate;
  final Value<bool> reminderEnabled;
  final Value<String?> reminderTime;
  final Value<String> status;
  final Value<int> rowid;
  const TransactionsCompanion({
    this.uuid = const Value.absent(),
    this.amount = const Value.absent(),
    this.type = const Value.absent(),
    this.description = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.accountId = const Value.absent(),
    this.paymentAppId = const Value.absent(),
    this.partyId = const Value.absent(),
    this.paymentDetails = const Value.absent(),
    this.beneficiaryDetails = const Value.absent(),
    this.isRecurring = const Value.absent(),
    this.payee = const Value.absent(),
    this.frequency = const Value.absent(),
    this.nextDueDate = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransactionsCompanion.insert({
    required String uuid,
    required double amount,
    required String type,
    this.description = const Value.absent(),
    required DateTime timestamp,
    required String categoryId,
    required String accountId,
    this.paymentAppId = const Value.absent(),
    this.partyId = const Value.absent(),
    this.paymentDetails = const Value.absent(),
    this.beneficiaryDetails = const Value.absent(),
    this.isRecurring = const Value.absent(),
    this.payee = const Value.absent(),
    this.frequency = const Value.absent(),
    this.nextDueDate = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       amount = Value(amount),
       type = Value(type),
       timestamp = Value(timestamp),
       categoryId = Value(categoryId),
       accountId = Value(accountId);
  static Insertable<Transaction> custom({
    Expression<String>? uuid,
    Expression<double>? amount,
    Expression<String>? type,
    Expression<String>? description,
    Expression<DateTime>? timestamp,
    Expression<String>? categoryId,
    Expression<String>? accountId,
    Expression<String>? paymentAppId,
    Expression<String>? partyId,
    Expression<String>? paymentDetails,
    Expression<String>? beneficiaryDetails,
    Expression<bool>? isRecurring,
    Expression<String>? payee,
    Expression<String>? frequency,
    Expression<DateTime>? nextDueDate,
    Expression<bool>? reminderEnabled,
    Expression<String>? reminderTime,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (amount != null) 'amount': amount,
      if (type != null) 'type': type,
      if (description != null) 'description': description,
      if (timestamp != null) 'timestamp': timestamp,
      if (categoryId != null) 'category_id': categoryId,
      if (accountId != null) 'account_id': accountId,
      if (paymentAppId != null) 'payment_app_id': paymentAppId,
      if (partyId != null) 'party_id': partyId,
      if (paymentDetails != null) 'payment_details': paymentDetails,
      if (beneficiaryDetails != null) 'beneficiary_details': beneficiaryDetails,
      if (isRecurring != null) 'is_recurring': isRecurring,
      if (payee != null) 'payee': payee,
      if (frequency != null) 'frequency': frequency,
      if (nextDueDate != null) 'next_due_date': nextDueDate,
      if (reminderEnabled != null) 'reminder_enabled': reminderEnabled,
      if (reminderTime != null) 'reminder_time': reminderTime,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransactionsCompanion copyWith({
    Value<String>? uuid,
    Value<double>? amount,
    Value<String>? type,
    Value<String?>? description,
    Value<DateTime>? timestamp,
    Value<String>? categoryId,
    Value<String>? accountId,
    Value<String?>? paymentAppId,
    Value<String?>? partyId,
    Value<String?>? paymentDetails,
    Value<String?>? beneficiaryDetails,
    Value<bool>? isRecurring,
    Value<String?>? payee,
    Value<String?>? frequency,
    Value<DateTime?>? nextDueDate,
    Value<bool>? reminderEnabled,
    Value<String?>? reminderTime,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return TransactionsCompanion(
      uuid: uuid ?? this.uuid,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      description: description ?? this.description,
      timestamp: timestamp ?? this.timestamp,
      categoryId: categoryId ?? this.categoryId,
      accountId: accountId ?? this.accountId,
      paymentAppId: paymentAppId ?? this.paymentAppId,
      partyId: partyId ?? this.partyId,
      paymentDetails: paymentDetails ?? this.paymentDetails,
      beneficiaryDetails: beneficiaryDetails ?? this.beneficiaryDetails,
      isRecurring: isRecurring ?? this.isRecurring,
      payee: payee ?? this.payee,
      frequency: frequency ?? this.frequency,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      reminderTime: reminderTime ?? this.reminderTime,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (paymentAppId.present) {
      map['payment_app_id'] = Variable<String>(paymentAppId.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<String>(partyId.value);
    }
    if (paymentDetails.present) {
      map['payment_details'] = Variable<String>(paymentDetails.value);
    }
    if (beneficiaryDetails.present) {
      map['beneficiary_details'] = Variable<String>(beneficiaryDetails.value);
    }
    if (isRecurring.present) {
      map['is_recurring'] = Variable<bool>(isRecurring.value);
    }
    if (payee.present) {
      map['payee'] = Variable<String>(payee.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (nextDueDate.present) {
      map['next_due_date'] = Variable<DateTime>(nextDueDate.value);
    }
    if (reminderEnabled.present) {
      map['reminder_enabled'] = Variable<bool>(reminderEnabled.value);
    }
    if (reminderTime.present) {
      map['reminder_time'] = Variable<String>(reminderTime.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('amount: $amount, ')
          ..write('type: $type, ')
          ..write('description: $description, ')
          ..write('timestamp: $timestamp, ')
          ..write('categoryId: $categoryId, ')
          ..write('accountId: $accountId, ')
          ..write('paymentAppId: $paymentAppId, ')
          ..write('partyId: $partyId, ')
          ..write('paymentDetails: $paymentDetails, ')
          ..write('beneficiaryDetails: $beneficiaryDetails, ')
          ..write('isRecurring: $isRecurring, ')
          ..write('payee: $payee, ')
          ..write('frequency: $frequency, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BankEntitiesTable extends BankEntities
    with TableInfo<$BankEntitiesTable, BankEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BankEntitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _senderIdPatternMeta = const VerificationMeta(
    'senderIdPattern',
  );
  @override
  late final GeneratedColumn<String> senderIdPattern = GeneratedColumn<String>(
    'sender_id_pattern',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _linkedAccountIdMeta = const VerificationMeta(
    'linkedAccountId',
  );
  @override
  late final GeneratedColumn<String> linkedAccountId = GeneratedColumn<String>(
    'linked_account_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (uuid)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    name,
    senderIdPattern,
    isEnabled,
    linkedAccountId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bank_entities';
  @override
  VerificationContext validateIntegrity(
    Insertable<BankEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sender_id_pattern')) {
      context.handle(
        _senderIdPatternMeta,
        senderIdPattern.isAcceptableOrUnknown(
          data['sender_id_pattern']!,
          _senderIdPatternMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_senderIdPatternMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('linked_account_id')) {
      context.handle(
        _linkedAccountIdMeta,
        linkedAccountId.isAcceptableOrUnknown(
          data['linked_account_id']!,
          _linkedAccountIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  BankEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BankEntity(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      senderIdPattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sender_id_pattern'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      linkedAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_account_id'],
      ),
    );
  }

  @override
  $BankEntitiesTable createAlias(String alias) {
    return $BankEntitiesTable(attachedDatabase, alias);
  }
}

class BankEntity extends DataClass implements Insertable<BankEntity> {
  final String uuid;
  final String name;
  final String senderIdPattern;
  final bool isEnabled;
  final String? linkedAccountId;
  const BankEntity({
    required this.uuid,
    required this.name,
    required this.senderIdPattern,
    required this.isEnabled,
    this.linkedAccountId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['name'] = Variable<String>(name);
    map['sender_id_pattern'] = Variable<String>(senderIdPattern);
    map['is_enabled'] = Variable<bool>(isEnabled);
    if (!nullToAbsent || linkedAccountId != null) {
      map['linked_account_id'] = Variable<String>(linkedAccountId);
    }
    return map;
  }

  BankEntitiesCompanion toCompanion(bool nullToAbsent) {
    return BankEntitiesCompanion(
      uuid: Value(uuid),
      name: Value(name),
      senderIdPattern: Value(senderIdPattern),
      isEnabled: Value(isEnabled),
      linkedAccountId: linkedAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedAccountId),
    );
  }

  factory BankEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BankEntity(
      uuid: serializer.fromJson<String>(json['uuid']),
      name: serializer.fromJson<String>(json['name']),
      senderIdPattern: serializer.fromJson<String>(json['senderIdPattern']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      linkedAccountId: serializer.fromJson<String?>(json['linkedAccountId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'name': serializer.toJson<String>(name),
      'senderIdPattern': serializer.toJson<String>(senderIdPattern),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'linkedAccountId': serializer.toJson<String?>(linkedAccountId),
    };
  }

  BankEntity copyWith({
    String? uuid,
    String? name,
    String? senderIdPattern,
    bool? isEnabled,
    Value<String?> linkedAccountId = const Value.absent(),
  }) => BankEntity(
    uuid: uuid ?? this.uuid,
    name: name ?? this.name,
    senderIdPattern: senderIdPattern ?? this.senderIdPattern,
    isEnabled: isEnabled ?? this.isEnabled,
    linkedAccountId: linkedAccountId.present
        ? linkedAccountId.value
        : this.linkedAccountId,
  );
  BankEntity copyWithCompanion(BankEntitiesCompanion data) {
    return BankEntity(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      name: data.name.present ? data.name.value : this.name,
      senderIdPattern: data.senderIdPattern.present
          ? data.senderIdPattern.value
          : this.senderIdPattern,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      linkedAccountId: data.linkedAccountId.present
          ? data.linkedAccountId.value
          : this.linkedAccountId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BankEntity(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('senderIdPattern: $senderIdPattern, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('linkedAccountId: $linkedAccountId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(uuid, name, senderIdPattern, isEnabled, linkedAccountId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BankEntity &&
          other.uuid == this.uuid &&
          other.name == this.name &&
          other.senderIdPattern == this.senderIdPattern &&
          other.isEnabled == this.isEnabled &&
          other.linkedAccountId == this.linkedAccountId);
}

class BankEntitiesCompanion extends UpdateCompanion<BankEntity> {
  final Value<String> uuid;
  final Value<String> name;
  final Value<String> senderIdPattern;
  final Value<bool> isEnabled;
  final Value<String?> linkedAccountId;
  final Value<int> rowid;
  const BankEntitiesCompanion({
    this.uuid = const Value.absent(),
    this.name = const Value.absent(),
    this.senderIdPattern = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.linkedAccountId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BankEntitiesCompanion.insert({
    required String uuid,
    required String name,
    required String senderIdPattern,
    this.isEnabled = const Value.absent(),
    this.linkedAccountId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       name = Value(name),
       senderIdPattern = Value(senderIdPattern);
  static Insertable<BankEntity> custom({
    Expression<String>? uuid,
    Expression<String>? name,
    Expression<String>? senderIdPattern,
    Expression<bool>? isEnabled,
    Expression<String>? linkedAccountId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (name != null) 'name': name,
      if (senderIdPattern != null) 'sender_id_pattern': senderIdPattern,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (linkedAccountId != null) 'linked_account_id': linkedAccountId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BankEntitiesCompanion copyWith({
    Value<String>? uuid,
    Value<String>? name,
    Value<String>? senderIdPattern,
    Value<bool>? isEnabled,
    Value<String?>? linkedAccountId,
    Value<int>? rowid,
  }) {
    return BankEntitiesCompanion(
      uuid: uuid ?? this.uuid,
      name: name ?? this.name,
      senderIdPattern: senderIdPattern ?? this.senderIdPattern,
      isEnabled: isEnabled ?? this.isEnabled,
      linkedAccountId: linkedAccountId ?? this.linkedAccountId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (senderIdPattern.present) {
      map['sender_id_pattern'] = Variable<String>(senderIdPattern.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (linkedAccountId.present) {
      map['linked_account_id'] = Variable<String>(linkedAccountId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BankEntitiesCompanion(')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('senderIdPattern: $senderIdPattern, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('linkedAccountId: $linkedAccountId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $InvestmentsTable investments = $InvestmentsTable(this);
  late final $LiabilitiesTable liabilities = $LiabilitiesTable(this);
  late final $PaymentAppsTable paymentApps = $PaymentAppsTable(this);
  late final $PartiesTable parties = $PartiesTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $BankEntitiesTable bankEntities = $BankEntitiesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    categories,
    accounts,
    investments,
    liabilities,
    paymentApps,
    parties,
    transactions,
    bankEntities,
  ];
}

typedef $$CategoriesTableCreateCompanionBuilder =
    CategoriesCompanion Function({
      required String uuid,
      required String name,
      Value<String?> parentId,
      Value<String?> icon,
      required String type,
      Value<int> displayOrder,
      Value<double?> budgetLimit,
      Value<int> rowid,
    });
typedef $$CategoriesTableUpdateCompanionBuilder =
    CategoriesCompanion Function({
      Value<String> uuid,
      Value<String> name,
      Value<String?> parentId,
      Value<String?> icon,
      Value<String> type,
      Value<int> displayOrder,
      Value<double?> budgetLimit,
      Value<int> rowid,
    });

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, Category> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: $_aliasNameGenerator(
      db.categories.uuid,
      db.transactions.categoryId,
    ),
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.categoryId.uuid.sqlEquals($_itemColumn<String>('uuid')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get budgetLimit => $composableBuilder(
    column: $table.budgetLimit,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.categoryId,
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
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get budgetLimit => $composableBuilder(
    column: $table.budgetLimit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => column,
  );

  GeneratedColumn<double> get budgetLimit => $composableBuilder(
    column: $table.budgetLimit,
    builder: (column) => column,
  );

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.categoryId,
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
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          Category,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (Category, $$CategoriesTableReferences),
          Category,
          PrefetchHooks Function({bool transactionsRefs})
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
                Value<double?> budgetLimit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion(
                uuid: uuid,
                name: name,
                parentId: parentId,
                icon: icon,
                type: type,
                displayOrder: displayOrder,
                budgetLimit: budgetLimit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String name,
                Value<String?> parentId = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                required String type,
                Value<int> displayOrder = const Value.absent(),
                Value<double?> budgetLimit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriesCompanion.insert(
                uuid: uuid,
                name: name,
                parentId: parentId,
                icon: icon,
                type: type,
                displayOrder: displayOrder,
                budgetLimit: budgetLimit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (transactionsRefs) db.transactions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (transactionsRefs)
                    await $_getPrefetchedData<
                      Category,
                      $CategoriesTable,
                      Transaction
                    >(
                      currentTable: table,
                      referencedTable: $$CategoriesTableReferences
                          ._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).transactionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.categoryId == item.uuid,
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

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      Category,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (Category, $$CategoriesTableReferences),
      Category,
      PrefetchHooks Function({bool transactionsRefs})
    >;
typedef $$AccountsTableCreateCompanionBuilder =
    AccountsCompanion Function({
      required String uuid,
      required String name,
      required AccountType accountType,
      Value<double> balance,
      Value<double?> creditLimit,
      Value<String?> accountNumber,
      Value<String?> bankName,
      Value<String?> cardNetwork,
      Value<DateTime?> expiryDate,
      Value<bool> isUpiEnabled,
      Value<int> rowid,
    });
typedef $$AccountsTableUpdateCompanionBuilder =
    AccountsCompanion Function({
      Value<String> uuid,
      Value<String> name,
      Value<AccountType> accountType,
      Value<double> balance,
      Value<double?> creditLimit,
      Value<String?> accountNumber,
      Value<String?> bankName,
      Value<String?> cardNetwork,
      Value<DateTime?> expiryDate,
      Value<bool> isUpiEnabled,
      Value<int> rowid,
    });

final class $$AccountsTableReferences
    extends BaseReferences<_$AppDatabase, $AccountsTable, Account> {
  $$AccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$InvestmentsTable, List<Investment>>
  _investmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.investments,
    aliasName: $_aliasNameGenerator(
      db.accounts.uuid,
      db.investments.linkedAccountId,
    ),
  );

  $$InvestmentsTableProcessedTableManager get investmentsRefs {
    final manager = $$InvestmentsTableTableManager($_db, $_db.investments)
        .filter(
          (f) =>
              f.linkedAccountId.uuid.sqlEquals($_itemColumn<String>('uuid')!),
        );

    final cache = $_typedResult.readTableOrNull(_investmentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LiabilitiesTable, List<Liability>>
  _liabilitiesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.liabilities,
    aliasName: $_aliasNameGenerator(
      db.accounts.uuid,
      db.liabilities.linkedAccountId,
    ),
  );

  $$LiabilitiesTableProcessedTableManager get liabilitiesRefs {
    final manager = $$LiabilitiesTableTableManager($_db, $_db.liabilities)
        .filter(
          (f) =>
              f.linkedAccountId.uuid.sqlEquals($_itemColumn<String>('uuid')!),
        );

    final cache = $_typedResult.readTableOrNull(_liabilitiesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: $_aliasNameGenerator(
      db.accounts.uuid,
      db.transactions.accountId,
    ),
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.accountId.uuid.sqlEquals($_itemColumn<String>('uuid')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BankEntitiesTable, List<BankEntity>>
  _bankEntitiesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.bankEntities,
    aliasName: $_aliasNameGenerator(
      db.accounts.uuid,
      db.bankEntities.linkedAccountId,
    ),
  );

  $$BankEntitiesTableProcessedTableManager get bankEntitiesRefs {
    final manager = $$BankEntitiesTableTableManager($_db, $_db.bankEntities)
        .filter(
          (f) =>
              f.linkedAccountId.uuid.sqlEquals($_itemColumn<String>('uuid')!),
        );

    final cache = $_typedResult.readTableOrNull(_bankEntitiesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AccountType, AccountType, int>
  get accountType => $composableBuilder(
    column: $table.accountType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditLimit => $composableBuilder(
    column: $table.creditLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardNetwork => $composableBuilder(
    column: $table.cardNetwork,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUpiEnabled => $composableBuilder(
    column: $table.isUpiEnabled,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> investmentsRefs(
    Expression<bool> Function($$InvestmentsTableFilterComposer f) f,
  ) {
    final $$InvestmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.investments,
      getReferencedColumn: (t) => t.linkedAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InvestmentsTableFilterComposer(
            $db: $db,
            $table: $db.investments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> liabilitiesRefs(
    Expression<bool> Function($$LiabilitiesTableFilterComposer f) f,
  ) {
    final $$LiabilitiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.liabilities,
      getReferencedColumn: (t) => t.linkedAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LiabilitiesTableFilterComposer(
            $db: $db,
            $table: $db.liabilities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.accountId,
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
    return f(composer);
  }

  Expression<bool> bankEntitiesRefs(
    Expression<bool> Function($$BankEntitiesTableFilterComposer f) f,
  ) {
    final $$BankEntitiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.bankEntities,
      getReferencedColumn: (t) => t.linkedAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BankEntitiesTableFilterComposer(
            $db: $db,
            $table: $db.bankEntities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accountType => $composableBuilder(
    column: $table.accountType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditLimit => $composableBuilder(
    column: $table.creditLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardNetwork => $composableBuilder(
    column: $table.cardNetwork,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUpiEnabled => $composableBuilder(
    column: $table.isUpiEnabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AccountType, int> get accountType =>
      $composableBuilder(
        column: $table.accountType,
        builder: (column) => column,
      );

  GeneratedColumn<double> get balance =>
      $composableBuilder(column: $table.balance, builder: (column) => column);

  GeneratedColumn<double> get creditLimit => $composableBuilder(
    column: $table.creditLimit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumn<String> get cardNetwork => $composableBuilder(
    column: $table.cardNetwork,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isUpiEnabled => $composableBuilder(
    column: $table.isUpiEnabled,
    builder: (column) => column,
  );

  Expression<T> investmentsRefs<T extends Object>(
    Expression<T> Function($$InvestmentsTableAnnotationComposer a) f,
  ) {
    final $$InvestmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.investments,
      getReferencedColumn: (t) => t.linkedAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InvestmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.investments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> liabilitiesRefs<T extends Object>(
    Expression<T> Function($$LiabilitiesTableAnnotationComposer a) f,
  ) {
    final $$LiabilitiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.liabilities,
      getReferencedColumn: (t) => t.linkedAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LiabilitiesTableAnnotationComposer(
            $db: $db,
            $table: $db.liabilities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.accountId,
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
    return f(composer);
  }

  Expression<T> bankEntitiesRefs<T extends Object>(
    Expression<T> Function($$BankEntitiesTableAnnotationComposer a) f,
  ) {
    final $$BankEntitiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.bankEntities,
      getReferencedColumn: (t) => t.linkedAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BankEntitiesTableAnnotationComposer(
            $db: $db,
            $table: $db.bankEntities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTable,
          Account,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (Account, $$AccountsTableReferences),
          Account,
          PrefetchHooks Function({
            bool investmentsRefs,
            bool liabilitiesRefs,
            bool transactionsRefs,
            bool bankEntitiesRefs,
          })
        > {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<AccountType> accountType = const Value.absent(),
                Value<double> balance = const Value.absent(),
                Value<double?> creditLimit = const Value.absent(),
                Value<String?> accountNumber = const Value.absent(),
                Value<String?> bankName = const Value.absent(),
                Value<String?> cardNetwork = const Value.absent(),
                Value<DateTime?> expiryDate = const Value.absent(),
                Value<bool> isUpiEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion(
                uuid: uuid,
                name: name,
                accountType: accountType,
                balance: balance,
                creditLimit: creditLimit,
                accountNumber: accountNumber,
                bankName: bankName,
                cardNetwork: cardNetwork,
                expiryDate: expiryDate,
                isUpiEnabled: isUpiEnabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String name,
                required AccountType accountType,
                Value<double> balance = const Value.absent(),
                Value<double?> creditLimit = const Value.absent(),
                Value<String?> accountNumber = const Value.absent(),
                Value<String?> bankName = const Value.absent(),
                Value<String?> cardNetwork = const Value.absent(),
                Value<DateTime?> expiryDate = const Value.absent(),
                Value<bool> isUpiEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AccountsCompanion.insert(
                uuid: uuid,
                name: name,
                accountType: accountType,
                balance: balance,
                creditLimit: creditLimit,
                accountNumber: accountNumber,
                bankName: bankName,
                cardNetwork: cardNetwork,
                expiryDate: expiryDate,
                isUpiEnabled: isUpiEnabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                investmentsRefs = false,
                liabilitiesRefs = false,
                transactionsRefs = false,
                bankEntitiesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (investmentsRefs) db.investments,
                    if (liabilitiesRefs) db.liabilities,
                    if (transactionsRefs) db.transactions,
                    if (bankEntitiesRefs) db.bankEntities,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (investmentsRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          Investment
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._investmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).investmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.linkedAccountId == item.uuid,
                              ),
                          typedResults: items,
                        ),
                      if (liabilitiesRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          Liability
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._liabilitiesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).liabilitiesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.linkedAccountId == item.uuid,
                              ),
                          typedResults: items,
                        ),
                      if (transactionsRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          Transaction
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.accountId == item.uuid,
                              ),
                          typedResults: items,
                        ),
                      if (bankEntitiesRefs)
                        await $_getPrefetchedData<
                          Account,
                          $AccountsTable,
                          BankEntity
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._bankEntitiesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).bankEntitiesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.linkedAccountId == item.uuid,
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

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTable,
      Account,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (Account, $$AccountsTableReferences),
      Account,
      PrefetchHooks Function({
        bool investmentsRefs,
        bool liabilitiesRefs,
        bool transactionsRefs,
        bool bankEntitiesRefs,
      })
    >;
typedef $$InvestmentsTableCreateCompanionBuilder =
    InvestmentsCompanion Function({
      required String uuid,
      required String name,
      required InvestmentType investmentType,
      Value<String?> linkedAccountId,
      Value<double?> initialAmount,
      Value<double?> currentValue,
      Value<double?> interestRate,
      Value<int?> tenureDays,
      Value<DateTime?> startDate,
      Value<bool> isSIP,
      Value<int> rowid,
    });
typedef $$InvestmentsTableUpdateCompanionBuilder =
    InvestmentsCompanion Function({
      Value<String> uuid,
      Value<String> name,
      Value<InvestmentType> investmentType,
      Value<String?> linkedAccountId,
      Value<double?> initialAmount,
      Value<double?> currentValue,
      Value<double?> interestRate,
      Value<int?> tenureDays,
      Value<DateTime?> startDate,
      Value<bool> isSIP,
      Value<int> rowid,
    });

final class $$InvestmentsTableReferences
    extends BaseReferences<_$AppDatabase, $InvestmentsTable, Investment> {
  $$InvestmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _linkedAccountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias(
        $_aliasNameGenerator(db.investments.linkedAccountId, db.accounts.uuid),
      );

  $$AccountsTableProcessedTableManager? get linkedAccountId {
    final $_column = $_itemColumn<String>('linked_account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.uuid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_linkedAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InvestmentsTableFilterComposer
    extends Composer<_$AppDatabase, $InvestmentsTable> {
  $$InvestmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<InvestmentType, InvestmentType, int>
  get investmentType => $composableBuilder(
    column: $table.investmentType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get initialAmount => $composableBuilder(
    column: $table.initialAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tenureDays => $composableBuilder(
    column: $table.tenureDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSIP => $composableBuilder(
    column: $table.isSIP,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get linkedAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvestmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $InvestmentsTable> {
  $$InvestmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get investmentType => $composableBuilder(
    column: $table.investmentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get initialAmount => $composableBuilder(
    column: $table.initialAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tenureDays => $composableBuilder(
    column: $table.tenureDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSIP => $composableBuilder(
    column: $table.isSIP,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get linkedAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvestmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvestmentsTable> {
  $$InvestmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<InvestmentType, int> get investmentType =>
      $composableBuilder(
        column: $table.investmentType,
        builder: (column) => column,
      );

  GeneratedColumn<double> get initialAmount => $composableBuilder(
    column: $table.initialAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentValue => $composableBuilder(
    column: $table.currentValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tenureDays => $composableBuilder(
    column: $table.tenureDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<bool> get isSIP =>
      $composableBuilder(column: $table.isSIP, builder: (column) => column);

  $$AccountsTableAnnotationComposer get linkedAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvestmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InvestmentsTable,
          Investment,
          $$InvestmentsTableFilterComposer,
          $$InvestmentsTableOrderingComposer,
          $$InvestmentsTableAnnotationComposer,
          $$InvestmentsTableCreateCompanionBuilder,
          $$InvestmentsTableUpdateCompanionBuilder,
          (Investment, $$InvestmentsTableReferences),
          Investment,
          PrefetchHooks Function({bool linkedAccountId})
        > {
  $$InvestmentsTableTableManager(_$AppDatabase db, $InvestmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvestmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InvestmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InvestmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<InvestmentType> investmentType = const Value.absent(),
                Value<String?> linkedAccountId = const Value.absent(),
                Value<double?> initialAmount = const Value.absent(),
                Value<double?> currentValue = const Value.absent(),
                Value<double?> interestRate = const Value.absent(),
                Value<int?> tenureDays = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<bool> isSIP = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InvestmentsCompanion(
                uuid: uuid,
                name: name,
                investmentType: investmentType,
                linkedAccountId: linkedAccountId,
                initialAmount: initialAmount,
                currentValue: currentValue,
                interestRate: interestRate,
                tenureDays: tenureDays,
                startDate: startDate,
                isSIP: isSIP,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String name,
                required InvestmentType investmentType,
                Value<String?> linkedAccountId = const Value.absent(),
                Value<double?> initialAmount = const Value.absent(),
                Value<double?> currentValue = const Value.absent(),
                Value<double?> interestRate = const Value.absent(),
                Value<int?> tenureDays = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<bool> isSIP = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InvestmentsCompanion.insert(
                uuid: uuid,
                name: name,
                investmentType: investmentType,
                linkedAccountId: linkedAccountId,
                initialAmount: initialAmount,
                currentValue: currentValue,
                interestRate: interestRate,
                tenureDays: tenureDays,
                startDate: startDate,
                isSIP: isSIP,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$InvestmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({linkedAccountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                    if (linkedAccountId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.linkedAccountId,
                                referencedTable: $$InvestmentsTableReferences
                                    ._linkedAccountIdTable(db),
                                referencedColumn: $$InvestmentsTableReferences
                                    ._linkedAccountIdTable(db)
                                    .uuid,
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

typedef $$InvestmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InvestmentsTable,
      Investment,
      $$InvestmentsTableFilterComposer,
      $$InvestmentsTableOrderingComposer,
      $$InvestmentsTableAnnotationComposer,
      $$InvestmentsTableCreateCompanionBuilder,
      $$InvestmentsTableUpdateCompanionBuilder,
      (Investment, $$InvestmentsTableReferences),
      Investment,
      PrefetchHooks Function({bool linkedAccountId})
    >;
typedef $$LiabilitiesTableCreateCompanionBuilder =
    LiabilitiesCompanion Function({
      required String uuid,
      required String name,
      required LiabilityType liabilityType,
      Value<String?> linkedAccountId,
      Value<double?> principalAmount,
      Value<double?> interestRate,
      Value<int?> tenureMonths,
      Value<int?> tenureDays,
      Value<double?> emiAmount,
      Value<double?> processingFee,
      Value<double?> gstOnProcessingFee,
      Value<double?> gstOnInterest,
      Value<DateTime?> startDate,
      Value<int> rowid,
    });
typedef $$LiabilitiesTableUpdateCompanionBuilder =
    LiabilitiesCompanion Function({
      Value<String> uuid,
      Value<String> name,
      Value<LiabilityType> liabilityType,
      Value<String?> linkedAccountId,
      Value<double?> principalAmount,
      Value<double?> interestRate,
      Value<int?> tenureMonths,
      Value<int?> tenureDays,
      Value<double?> emiAmount,
      Value<double?> processingFee,
      Value<double?> gstOnProcessingFee,
      Value<double?> gstOnInterest,
      Value<DateTime?> startDate,
      Value<int> rowid,
    });

final class $$LiabilitiesTableReferences
    extends BaseReferences<_$AppDatabase, $LiabilitiesTable, Liability> {
  $$LiabilitiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _linkedAccountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias(
        $_aliasNameGenerator(db.liabilities.linkedAccountId, db.accounts.uuid),
      );

  $$AccountsTableProcessedTableManager? get linkedAccountId {
    final $_column = $_itemColumn<String>('linked_account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.uuid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_linkedAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LiabilitiesTableFilterComposer
    extends Composer<_$AppDatabase, $LiabilitiesTable> {
  $$LiabilitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LiabilityType, LiabilityType, int>
  get liabilityType => $composableBuilder(
    column: $table.liabilityType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get principalAmount => $composableBuilder(
    column: $table.principalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tenureMonths => $composableBuilder(
    column: $table.tenureMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tenureDays => $composableBuilder(
    column: $table.tenureDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get emiAmount => $composableBuilder(
    column: $table.emiAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get processingFee => $composableBuilder(
    column: $table.processingFee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gstOnProcessingFee => $composableBuilder(
    column: $table.gstOnProcessingFee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gstOnInterest => $composableBuilder(
    column: $table.gstOnInterest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get linkedAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LiabilitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $LiabilitiesTable> {
  $$LiabilitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get liabilityType => $composableBuilder(
    column: $table.liabilityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get principalAmount => $composableBuilder(
    column: $table.principalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tenureMonths => $composableBuilder(
    column: $table.tenureMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tenureDays => $composableBuilder(
    column: $table.tenureDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get emiAmount => $composableBuilder(
    column: $table.emiAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get processingFee => $composableBuilder(
    column: $table.processingFee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gstOnProcessingFee => $composableBuilder(
    column: $table.gstOnProcessingFee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gstOnInterest => $composableBuilder(
    column: $table.gstOnInterest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get linkedAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LiabilitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LiabilitiesTable> {
  $$LiabilitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LiabilityType, int> get liabilityType =>
      $composableBuilder(
        column: $table.liabilityType,
        builder: (column) => column,
      );

  GeneratedColumn<double> get principalAmount => $composableBuilder(
    column: $table.principalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get interestRate => $composableBuilder(
    column: $table.interestRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tenureMonths => $composableBuilder(
    column: $table.tenureMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tenureDays => $composableBuilder(
    column: $table.tenureDays,
    builder: (column) => column,
  );

  GeneratedColumn<double> get emiAmount =>
      $composableBuilder(column: $table.emiAmount, builder: (column) => column);

  GeneratedColumn<double> get processingFee => $composableBuilder(
    column: $table.processingFee,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gstOnProcessingFee => $composableBuilder(
    column: $table.gstOnProcessingFee,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gstOnInterest => $composableBuilder(
    column: $table.gstOnInterest,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  $$AccountsTableAnnotationComposer get linkedAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LiabilitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LiabilitiesTable,
          Liability,
          $$LiabilitiesTableFilterComposer,
          $$LiabilitiesTableOrderingComposer,
          $$LiabilitiesTableAnnotationComposer,
          $$LiabilitiesTableCreateCompanionBuilder,
          $$LiabilitiesTableUpdateCompanionBuilder,
          (Liability, $$LiabilitiesTableReferences),
          Liability,
          PrefetchHooks Function({bool linkedAccountId})
        > {
  $$LiabilitiesTableTableManager(_$AppDatabase db, $LiabilitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LiabilitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LiabilitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LiabilitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<LiabilityType> liabilityType = const Value.absent(),
                Value<String?> linkedAccountId = const Value.absent(),
                Value<double?> principalAmount = const Value.absent(),
                Value<double?> interestRate = const Value.absent(),
                Value<int?> tenureMonths = const Value.absent(),
                Value<int?> tenureDays = const Value.absent(),
                Value<double?> emiAmount = const Value.absent(),
                Value<double?> processingFee = const Value.absent(),
                Value<double?> gstOnProcessingFee = const Value.absent(),
                Value<double?> gstOnInterest = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LiabilitiesCompanion(
                uuid: uuid,
                name: name,
                liabilityType: liabilityType,
                linkedAccountId: linkedAccountId,
                principalAmount: principalAmount,
                interestRate: interestRate,
                tenureMonths: tenureMonths,
                tenureDays: tenureDays,
                emiAmount: emiAmount,
                processingFee: processingFee,
                gstOnProcessingFee: gstOnProcessingFee,
                gstOnInterest: gstOnInterest,
                startDate: startDate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String name,
                required LiabilityType liabilityType,
                Value<String?> linkedAccountId = const Value.absent(),
                Value<double?> principalAmount = const Value.absent(),
                Value<double?> interestRate = const Value.absent(),
                Value<int?> tenureMonths = const Value.absent(),
                Value<int?> tenureDays = const Value.absent(),
                Value<double?> emiAmount = const Value.absent(),
                Value<double?> processingFee = const Value.absent(),
                Value<double?> gstOnProcessingFee = const Value.absent(),
                Value<double?> gstOnInterest = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LiabilitiesCompanion.insert(
                uuid: uuid,
                name: name,
                liabilityType: liabilityType,
                linkedAccountId: linkedAccountId,
                principalAmount: principalAmount,
                interestRate: interestRate,
                tenureMonths: tenureMonths,
                tenureDays: tenureDays,
                emiAmount: emiAmount,
                processingFee: processingFee,
                gstOnProcessingFee: gstOnProcessingFee,
                gstOnInterest: gstOnInterest,
                startDate: startDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LiabilitiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({linkedAccountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                    if (linkedAccountId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.linkedAccountId,
                                referencedTable: $$LiabilitiesTableReferences
                                    ._linkedAccountIdTable(db),
                                referencedColumn: $$LiabilitiesTableReferences
                                    ._linkedAccountIdTable(db)
                                    .uuid,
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

typedef $$LiabilitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LiabilitiesTable,
      Liability,
      $$LiabilitiesTableFilterComposer,
      $$LiabilitiesTableOrderingComposer,
      $$LiabilitiesTableAnnotationComposer,
      $$LiabilitiesTableCreateCompanionBuilder,
      $$LiabilitiesTableUpdateCompanionBuilder,
      (Liability, $$LiabilitiesTableReferences),
      Liability,
      PrefetchHooks Function({bool linkedAccountId})
    >;
typedef $$PaymentAppsTableCreateCompanionBuilder =
    PaymentAppsCompanion Function({
      required String uuid,
      required String name,
      Value<String?> icon,
      Value<int> rowid,
    });
typedef $$PaymentAppsTableUpdateCompanionBuilder =
    PaymentAppsCompanion Function({
      Value<String> uuid,
      Value<String> name,
      Value<String?> icon,
      Value<int> rowid,
    });

final class $$PaymentAppsTableReferences
    extends BaseReferences<_$AppDatabase, $PaymentAppsTable, PaymentApp> {
  $$PaymentAppsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: $_aliasNameGenerator(
      db.paymentApps.uuid,
      db.transactions.paymentAppId,
    ),
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager($_db, $_db.transactions)
        .filter(
          (f) => f.paymentAppId.uuid.sqlEquals($_itemColumn<String>('uuid')!),
        );

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PaymentAppsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentAppsTable> {
  $$PaymentAppsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.paymentAppId,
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
    return f(composer);
  }
}

class $$PaymentAppsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentAppsTable> {
  $$PaymentAppsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PaymentAppsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentAppsTable> {
  $$PaymentAppsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.paymentAppId,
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
    return f(composer);
  }
}

class $$PaymentAppsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentAppsTable,
          PaymentApp,
          $$PaymentAppsTableFilterComposer,
          $$PaymentAppsTableOrderingComposer,
          $$PaymentAppsTableAnnotationComposer,
          $$PaymentAppsTableCreateCompanionBuilder,
          $$PaymentAppsTableUpdateCompanionBuilder,
          (PaymentApp, $$PaymentAppsTableReferences),
          PaymentApp,
          PrefetchHooks Function({bool transactionsRefs})
        > {
  $$PaymentAppsTableTableManager(_$AppDatabase db, $PaymentAppsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentAppsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentAppsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentAppsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentAppsCompanion(
                uuid: uuid,
                name: name,
                icon: icon,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String name,
                Value<String?> icon = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentAppsCompanion.insert(
                uuid: uuid,
                name: name,
                icon: icon,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PaymentAppsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (transactionsRefs) db.transactions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (transactionsRefs)
                    await $_getPrefetchedData<
                      PaymentApp,
                      $PaymentAppsTable,
                      Transaction
                    >(
                      currentTable: table,
                      referencedTable: $$PaymentAppsTableReferences
                          ._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PaymentAppsTableReferences(
                            db,
                            table,
                            p0,
                          ).transactionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.paymentAppId == item.uuid,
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

typedef $$PaymentAppsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentAppsTable,
      PaymentApp,
      $$PaymentAppsTableFilterComposer,
      $$PaymentAppsTableOrderingComposer,
      $$PaymentAppsTableAnnotationComposer,
      $$PaymentAppsTableCreateCompanionBuilder,
      $$PaymentAppsTableUpdateCompanionBuilder,
      (PaymentApp, $$PaymentAppsTableReferences),
      PaymentApp,
      PrefetchHooks Function({bool transactionsRefs})
    >;
typedef $$PartiesTableCreateCompanionBuilder =
    PartiesCompanion Function({
      required String uuid,
      required String name,
      Value<String?> phone,
      Value<String> source,
      Value<int> rowid,
    });
typedef $$PartiesTableUpdateCompanionBuilder =
    PartiesCompanion Function({
      Value<String> uuid,
      Value<String> name,
      Value<String?> phone,
      Value<String> source,
      Value<int> rowid,
    });

final class $$PartiesTableReferences
    extends BaseReferences<_$AppDatabase, $PartiesTable, Party> {
  $$PartiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: $_aliasNameGenerator(db.parties.uuid, db.transactions.partyId),
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.partyId.uuid.sqlEquals($_itemColumn<String>('uuid')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PartiesTableFilterComposer
    extends Composer<_$AppDatabase, $PartiesTable> {
  $$PartiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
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

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.partyId,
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
    return f(composer);
  }
}

class $$PartiesTableOrderingComposer
    extends Composer<_$AppDatabase, $PartiesTable> {
  $$PartiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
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

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PartiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PartiesTable> {
  $$PartiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.uuid,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.partyId,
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
    return f(composer);
  }
}

class $$PartiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PartiesTable,
          Party,
          $$PartiesTableFilterComposer,
          $$PartiesTableOrderingComposer,
          $$PartiesTableAnnotationComposer,
          $$PartiesTableCreateCompanionBuilder,
          $$PartiesTableUpdateCompanionBuilder,
          (Party, $$PartiesTableReferences),
          Party,
          PrefetchHooks Function({bool transactionsRefs})
        > {
  $$PartiesTableTableManager(_$AppDatabase db, $PartiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PartiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PartiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PartiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PartiesCompanion(
                uuid: uuid,
                name: name,
                phone: phone,
                source: source,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String name,
                Value<String?> phone = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PartiesCompanion.insert(
                uuid: uuid,
                name: name,
                phone: phone,
                source: source,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PartiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (transactionsRefs) db.transactions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (transactionsRefs)
                    await $_getPrefetchedData<
                      Party,
                      $PartiesTable,
                      Transaction
                    >(
                      currentTable: table,
                      referencedTable: $$PartiesTableReferences
                          ._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$PartiesTableReferences(
                        db,
                        table,
                        p0,
                      ).transactionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.partyId == item.uuid),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PartiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PartiesTable,
      Party,
      $$PartiesTableFilterComposer,
      $$PartiesTableOrderingComposer,
      $$PartiesTableAnnotationComposer,
      $$PartiesTableCreateCompanionBuilder,
      $$PartiesTableUpdateCompanionBuilder,
      (Party, $$PartiesTableReferences),
      Party,
      PrefetchHooks Function({bool transactionsRefs})
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      required String uuid,
      required double amount,
      required String type,
      Value<String?> description,
      required DateTime timestamp,
      required String categoryId,
      required String accountId,
      Value<String?> paymentAppId,
      Value<String?> partyId,
      Value<String?> paymentDetails,
      Value<String?> beneficiaryDetails,
      Value<bool> isRecurring,
      Value<String?> payee,
      Value<String?> frequency,
      Value<DateTime?> nextDueDate,
      Value<bool> reminderEnabled,
      Value<String?> reminderTime,
      Value<String> status,
      Value<int> rowid,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<String> uuid,
      Value<double> amount,
      Value<String> type,
      Value<String?> description,
      Value<DateTime> timestamp,
      Value<String> categoryId,
      Value<String> accountId,
      Value<String?> paymentAppId,
      Value<String?> partyId,
      Value<String?> paymentDetails,
      Value<String?> beneficiaryDetails,
      Value<bool> isRecurring,
      Value<String?> payee,
      Value<String?> frequency,
      Value<DateTime?> nextDueDate,
      Value<bool> reminderEnabled,
      Value<String?> reminderTime,
      Value<String> status,
      Value<int> rowid,
    });

final class $$TransactionsTableReferences
    extends BaseReferences<_$AppDatabase, $TransactionsTable, Transaction> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias(
        $_aliasNameGenerator(db.transactions.categoryId, db.categories.uuid),
      );

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.uuid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias(
        $_aliasNameGenerator(db.transactions.accountId, db.accounts.uuid),
      );

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<String>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.uuid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PaymentAppsTable _paymentAppIdTable(_$AppDatabase db) =>
      db.paymentApps.createAlias(
        $_aliasNameGenerator(db.transactions.paymentAppId, db.paymentApps.uuid),
      );

  $$PaymentAppsTableProcessedTableManager? get paymentAppId {
    final $_column = $_itemColumn<String>('payment_app_id');
    if ($_column == null) return null;
    final manager = $$PaymentAppsTableTableManager(
      $_db,
      $_db.paymentApps,
    ).filter((f) => f.uuid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_paymentAppIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PartiesTable _partyIdTable(_$AppDatabase db) =>
      db.parties.createAlias(
        $_aliasNameGenerator(db.transactions.partyId, db.parties.uuid),
      );

  $$PartiesTableProcessedTableManager? get partyId {
    final $_column = $_itemColumn<String>('party_id');
    if ($_column == null) return null;
    final manager = $$PartiesTableTableManager(
      $_db,
      $_db.parties,
    ).filter((f) => f.uuid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_partyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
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
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentDetails => $composableBuilder(
    column: $table.paymentDetails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beneficiaryDetails => $composableBuilder(
    column: $table.beneficiaryDetails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRecurring => $composableBuilder(
    column: $table.isRecurring,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payee => $composableBuilder(
    column: $table.payee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentAppsTableFilterComposer get paymentAppId {
    final $$PaymentAppsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentAppId,
      referencedTable: $db.paymentApps,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentAppsTableFilterComposer(
            $db: $db,
            $table: $db.paymentApps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PartiesTableFilterComposer get partyId {
    final $$PartiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partyId,
      referencedTable: $db.parties,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartiesTableFilterComposer(
            $db: $db,
            $table: $db.parties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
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
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentDetails => $composableBuilder(
    column: $table.paymentDetails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beneficiaryDetails => $composableBuilder(
    column: $table.beneficiaryDetails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRecurring => $composableBuilder(
    column: $table.isRecurring,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payee => $composableBuilder(
    column: $table.payee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentAppsTableOrderingComposer get paymentAppId {
    final $$PaymentAppsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentAppId,
      referencedTable: $db.paymentApps,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentAppsTableOrderingComposer(
            $db: $db,
            $table: $db.paymentApps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PartiesTableOrderingComposer get partyId {
    final $$PartiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partyId,
      referencedTable: $db.parties,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartiesTableOrderingComposer(
            $db: $db,
            $table: $db.parties,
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
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get paymentDetails => $composableBuilder(
    column: $table.paymentDetails,
    builder: (column) => column,
  );

  GeneratedColumn<String> get beneficiaryDetails => $composableBuilder(
    column: $table.beneficiaryDetails,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRecurring => $composableBuilder(
    column: $table.isRecurring,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payee =>
      $composableBuilder(column: $table.payee, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<DateTime> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentAppsTableAnnotationComposer get paymentAppId {
    final $$PaymentAppsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentAppId,
      referencedTable: $db.paymentApps,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentAppsTableAnnotationComposer(
            $db: $db,
            $table: $db.paymentApps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PartiesTableAnnotationComposer get partyId {
    final $$PartiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partyId,
      referencedTable: $db.parties,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartiesTableAnnotationComposer(
            $db: $db,
            $table: $db.parties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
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
            bool categoryId,
            bool accountId,
            bool paymentAppId,
            bool partyId,
          })
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> accountId = const Value.absent(),
                Value<String?> paymentAppId = const Value.absent(),
                Value<String?> partyId = const Value.absent(),
                Value<String?> paymentDetails = const Value.absent(),
                Value<String?> beneficiaryDetails = const Value.absent(),
                Value<bool> isRecurring = const Value.absent(),
                Value<String?> payee = const Value.absent(),
                Value<String?> frequency = const Value.absent(),
                Value<DateTime?> nextDueDate = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<String?> reminderTime = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion(
                uuid: uuid,
                amount: amount,
                type: type,
                description: description,
                timestamp: timestamp,
                categoryId: categoryId,
                accountId: accountId,
                paymentAppId: paymentAppId,
                partyId: partyId,
                paymentDetails: paymentDetails,
                beneficiaryDetails: beneficiaryDetails,
                isRecurring: isRecurring,
                payee: payee,
                frequency: frequency,
                nextDueDate: nextDueDate,
                reminderEnabled: reminderEnabled,
                reminderTime: reminderTime,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required double amount,
                required String type,
                Value<String?> description = const Value.absent(),
                required DateTime timestamp,
                required String categoryId,
                required String accountId,
                Value<String?> paymentAppId = const Value.absent(),
                Value<String?> partyId = const Value.absent(),
                Value<String?> paymentDetails = const Value.absent(),
                Value<String?> beneficiaryDetails = const Value.absent(),
                Value<bool> isRecurring = const Value.absent(),
                Value<String?> payee = const Value.absent(),
                Value<String?> frequency = const Value.absent(),
                Value<DateTime?> nextDueDate = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<String?> reminderTime = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion.insert(
                uuid: uuid,
                amount: amount,
                type: type,
                description: description,
                timestamp: timestamp,
                categoryId: categoryId,
                accountId: accountId,
                paymentAppId: paymentAppId,
                partyId: partyId,
                paymentDetails: paymentDetails,
                beneficiaryDetails: beneficiaryDetails,
                isRecurring: isRecurring,
                payee: payee,
                frequency: frequency,
                nextDueDate: nextDueDate,
                reminderEnabled: reminderEnabled,
                reminderTime: reminderTime,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoryId = false,
                accountId = false,
                paymentAppId = false,
                partyId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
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
                        if (categoryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoryId,
                                    referencedTable:
                                        $$TransactionsTableReferences
                                            ._categoryIdTable(db),
                                    referencedColumn:
                                        $$TransactionsTableReferences
                                            ._categoryIdTable(db)
                                            .uuid,
                                  )
                                  as T;
                        }
                        if (accountId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.accountId,
                                    referencedTable:
                                        $$TransactionsTableReferences
                                            ._accountIdTable(db),
                                    referencedColumn:
                                        $$TransactionsTableReferences
                                            ._accountIdTable(db)
                                            .uuid,
                                  )
                                  as T;
                        }
                        if (paymentAppId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.paymentAppId,
                                    referencedTable:
                                        $$TransactionsTableReferences
                                            ._paymentAppIdTable(db),
                                    referencedColumn:
                                        $$TransactionsTableReferences
                                            ._paymentAppIdTable(db)
                                            .uuid,
                                  )
                                  as T;
                        }
                        if (partyId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.partyId,
                                    referencedTable:
                                        $$TransactionsTableReferences
                                            ._partyIdTable(db),
                                    referencedColumn:
                                        $$TransactionsTableReferences
                                            ._partyIdTable(db)
                                            .uuid,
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
        bool categoryId,
        bool accountId,
        bool paymentAppId,
        bool partyId,
      })
    >;
typedef $$BankEntitiesTableCreateCompanionBuilder =
    BankEntitiesCompanion Function({
      required String uuid,
      required String name,
      required String senderIdPattern,
      Value<bool> isEnabled,
      Value<String?> linkedAccountId,
      Value<int> rowid,
    });
typedef $$BankEntitiesTableUpdateCompanionBuilder =
    BankEntitiesCompanion Function({
      Value<String> uuid,
      Value<String> name,
      Value<String> senderIdPattern,
      Value<bool> isEnabled,
      Value<String?> linkedAccountId,
      Value<int> rowid,
    });

final class $$BankEntitiesTableReferences
    extends BaseReferences<_$AppDatabase, $BankEntitiesTable, BankEntity> {
  $$BankEntitiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AccountsTable _linkedAccountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias(
        $_aliasNameGenerator(db.bankEntities.linkedAccountId, db.accounts.uuid),
      );

  $$AccountsTableProcessedTableManager? get linkedAccountId {
    final $_column = $_itemColumn<String>('linked_account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.uuid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_linkedAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BankEntitiesTableFilterComposer
    extends Composer<_$AppDatabase, $BankEntitiesTable> {
  $$BankEntitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get senderIdPattern => $composableBuilder(
    column: $table.senderIdPattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get linkedAccountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BankEntitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $BankEntitiesTable> {
  $$BankEntitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get senderIdPattern => $composableBuilder(
    column: $table.senderIdPattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get linkedAccountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BankEntitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BankEntitiesTable> {
  $$BankEntitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get senderIdPattern => $composableBuilder(
    column: $table.senderIdPattern,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  $$AccountsTableAnnotationComposer get linkedAccountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.linkedAccountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.uuid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BankEntitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BankEntitiesTable,
          BankEntity,
          $$BankEntitiesTableFilterComposer,
          $$BankEntitiesTableOrderingComposer,
          $$BankEntitiesTableAnnotationComposer,
          $$BankEntitiesTableCreateCompanionBuilder,
          $$BankEntitiesTableUpdateCompanionBuilder,
          (BankEntity, $$BankEntitiesTableReferences),
          BankEntity,
          PrefetchHooks Function({bool linkedAccountId})
        > {
  $$BankEntitiesTableTableManager(_$AppDatabase db, $BankEntitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BankEntitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BankEntitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BankEntitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> senderIdPattern = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<String?> linkedAccountId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BankEntitiesCompanion(
                uuid: uuid,
                name: name,
                senderIdPattern: senderIdPattern,
                isEnabled: isEnabled,
                linkedAccountId: linkedAccountId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String name,
                required String senderIdPattern,
                Value<bool> isEnabled = const Value.absent(),
                Value<String?> linkedAccountId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BankEntitiesCompanion.insert(
                uuid: uuid,
                name: name,
                senderIdPattern: senderIdPattern,
                isEnabled: isEnabled,
                linkedAccountId: linkedAccountId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BankEntitiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({linkedAccountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                    if (linkedAccountId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.linkedAccountId,
                                referencedTable: $$BankEntitiesTableReferences
                                    ._linkedAccountIdTable(db),
                                referencedColumn: $$BankEntitiesTableReferences
                                    ._linkedAccountIdTable(db)
                                    .uuid,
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

typedef $$BankEntitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BankEntitiesTable,
      BankEntity,
      $$BankEntitiesTableFilterComposer,
      $$BankEntitiesTableOrderingComposer,
      $$BankEntitiesTableAnnotationComposer,
      $$BankEntitiesTableCreateCompanionBuilder,
      $$BankEntitiesTableUpdateCompanionBuilder,
      (BankEntity, $$BankEntitiesTableReferences),
      BankEntity,
      PrefetchHooks Function({bool linkedAccountId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$InvestmentsTableTableManager get investments =>
      $$InvestmentsTableTableManager(_db, _db.investments);
  $$LiabilitiesTableTableManager get liabilities =>
      $$LiabilitiesTableTableManager(_db, _db.liabilities);
  $$PaymentAppsTableTableManager get paymentApps =>
      $$PaymentAppsTableTableManager(_db, _db.paymentApps);
  $$PartiesTableTableManager get parties =>
      $$PartiesTableTableManager(_db, _db.parties);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$BankEntitiesTableTableManager get bankEntities =>
      $$BankEntitiesTableTableManager(_db, _db.bankEntities);
}
