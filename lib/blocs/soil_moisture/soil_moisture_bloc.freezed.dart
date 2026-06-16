// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'soil_moisture_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SoilMoistureEvent {
  int get plantId => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int plantId, int? page) viewSoilMoistureList,
    required TResult Function(int plantId) viewPlant,
    required TResult Function(
            int plantId, List<SoilMoisture> soilMoistures, int? page)
        viewPlantLoaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int plantId, int? page)? viewSoilMoistureList,
    TResult? Function(int plantId)? viewPlant,
    TResult? Function(int plantId, List<SoilMoisture> soilMoistures, int? page)?
        viewPlantLoaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int plantId, int? page)? viewSoilMoistureList,
    TResult Function(int plantId)? viewPlant,
    TResult Function(int plantId, List<SoilMoisture> soilMoistures, int? page)?
        viewPlantLoaded,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ViewSoilMoistureList value) viewSoilMoistureList,
    required TResult Function(_ViewPlant value) viewPlant,
    required TResult Function(_ViewPlantLoaded value) viewPlantLoaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ViewSoilMoistureList value)? viewSoilMoistureList,
    TResult? Function(_ViewPlant value)? viewPlant,
    TResult? Function(_ViewPlantLoaded value)? viewPlantLoaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ViewSoilMoistureList value)? viewSoilMoistureList,
    TResult Function(_ViewPlant value)? viewPlant,
    TResult Function(_ViewPlantLoaded value)? viewPlantLoaded,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $SoilMoistureEventCopyWith<SoilMoistureEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SoilMoistureEventCopyWith<$Res> {
  factory $SoilMoistureEventCopyWith(
          SoilMoistureEvent value, $Res Function(SoilMoistureEvent) then) =
      _$SoilMoistureEventCopyWithImpl<$Res, SoilMoistureEvent>;
  @useResult
  $Res call({int plantId});
}

/// @nodoc
class _$SoilMoistureEventCopyWithImpl<$Res, $Val extends SoilMoistureEvent>
    implements $SoilMoistureEventCopyWith<$Res> {
  _$SoilMoistureEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plantId = null,
  }) {
    return _then(_value.copyWith(
      plantId: null == plantId
          ? _value.plantId
          : plantId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ViewSoilMoistureListImplCopyWith<$Res>
    implements $SoilMoistureEventCopyWith<$Res> {
  factory _$$ViewSoilMoistureListImplCopyWith(_$ViewSoilMoistureListImpl value,
          $Res Function(_$ViewSoilMoistureListImpl) then) =
      __$$ViewSoilMoistureListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int plantId, int? page});
}

/// @nodoc
class __$$ViewSoilMoistureListImplCopyWithImpl<$Res>
    extends _$SoilMoistureEventCopyWithImpl<$Res, _$ViewSoilMoistureListImpl>
    implements _$$ViewSoilMoistureListImplCopyWith<$Res> {
  __$$ViewSoilMoistureListImplCopyWithImpl(_$ViewSoilMoistureListImpl _value,
      $Res Function(_$ViewSoilMoistureListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plantId = null,
    Object? page = freezed,
  }) {
    return _then(_$ViewSoilMoistureListImpl(
      plantId: null == plantId
          ? _value.plantId
          : plantId // ignore: cast_nullable_to_non_nullable
              as int,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$ViewSoilMoistureListImpl
    with DiagnosticableTreeMixin
    implements _ViewSoilMoistureList {
  const _$ViewSoilMoistureListImpl({required this.plantId, this.page});

  @override
  final int plantId;
  @override
  final int? page;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SoilMoistureEvent.viewSoilMoistureList(plantId: $plantId, page: $page)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(
          DiagnosticsProperty('type', 'SoilMoistureEvent.viewSoilMoistureList'))
      ..add(DiagnosticsProperty('plantId', plantId))
      ..add(DiagnosticsProperty('page', page));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ViewSoilMoistureListImpl &&
            (identical(other.plantId, plantId) || other.plantId == plantId) &&
            (identical(other.page, page) || other.page == page));
  }

  @override
  int get hashCode => Object.hash(runtimeType, plantId, page);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ViewSoilMoistureListImplCopyWith<_$ViewSoilMoistureListImpl>
      get copyWith =>
          __$$ViewSoilMoistureListImplCopyWithImpl<_$ViewSoilMoistureListImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int plantId, int? page) viewSoilMoistureList,
    required TResult Function(int plantId) viewPlant,
    required TResult Function(
            int plantId, List<SoilMoisture> soilMoistures, int? page)
        viewPlantLoaded,
  }) {
    return viewSoilMoistureList(plantId, page);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int plantId, int? page)? viewSoilMoistureList,
    TResult? Function(int plantId)? viewPlant,
    TResult? Function(int plantId, List<SoilMoisture> soilMoistures, int? page)?
        viewPlantLoaded,
  }) {
    return viewSoilMoistureList?.call(plantId, page);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int plantId, int? page)? viewSoilMoistureList,
    TResult Function(int plantId)? viewPlant,
    TResult Function(int plantId, List<SoilMoisture> soilMoistures, int? page)?
        viewPlantLoaded,
    required TResult orElse(),
  }) {
    if (viewSoilMoistureList != null) {
      return viewSoilMoistureList(plantId, page);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ViewSoilMoistureList value) viewSoilMoistureList,
    required TResult Function(_ViewPlant value) viewPlant,
    required TResult Function(_ViewPlantLoaded value) viewPlantLoaded,
  }) {
    return viewSoilMoistureList(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ViewSoilMoistureList value)? viewSoilMoistureList,
    TResult? Function(_ViewPlant value)? viewPlant,
    TResult? Function(_ViewPlantLoaded value)? viewPlantLoaded,
  }) {
    return viewSoilMoistureList?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ViewSoilMoistureList value)? viewSoilMoistureList,
    TResult Function(_ViewPlant value)? viewPlant,
    TResult Function(_ViewPlantLoaded value)? viewPlantLoaded,
    required TResult orElse(),
  }) {
    if (viewSoilMoistureList != null) {
      return viewSoilMoistureList(this);
    }
    return orElse();
  }
}

abstract class _ViewSoilMoistureList implements SoilMoistureEvent {
  const factory _ViewSoilMoistureList(
      {required final int plantId,
      final int? page}) = _$ViewSoilMoistureListImpl;

  @override
  int get plantId;
  int? get page;
  @override
  @JsonKey(ignore: true)
  _$$ViewSoilMoistureListImplCopyWith<_$ViewSoilMoistureListImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ViewPlantImplCopyWith<$Res>
    implements $SoilMoistureEventCopyWith<$Res> {
  factory _$$ViewPlantImplCopyWith(
          _$ViewPlantImpl value, $Res Function(_$ViewPlantImpl) then) =
      __$$ViewPlantImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int plantId});
}

/// @nodoc
class __$$ViewPlantImplCopyWithImpl<$Res>
    extends _$SoilMoistureEventCopyWithImpl<$Res, _$ViewPlantImpl>
    implements _$$ViewPlantImplCopyWith<$Res> {
  __$$ViewPlantImplCopyWithImpl(
      _$ViewPlantImpl _value, $Res Function(_$ViewPlantImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plantId = null,
  }) {
    return _then(_$ViewPlantImpl(
      plantId: null == plantId
          ? _value.plantId
          : plantId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ViewPlantImpl with DiagnosticableTreeMixin implements _ViewPlant {
  const _$ViewPlantImpl({required this.plantId});

  @override
  final int plantId;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SoilMoistureEvent.viewPlant(plantId: $plantId)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SoilMoistureEvent.viewPlant'))
      ..add(DiagnosticsProperty('plantId', plantId));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ViewPlantImpl &&
            (identical(other.plantId, plantId) || other.plantId == plantId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, plantId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ViewPlantImplCopyWith<_$ViewPlantImpl> get copyWith =>
      __$$ViewPlantImplCopyWithImpl<_$ViewPlantImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int plantId, int? page) viewSoilMoistureList,
    required TResult Function(int plantId) viewPlant,
    required TResult Function(
            int plantId, List<SoilMoisture> soilMoistures, int? page)
        viewPlantLoaded,
  }) {
    return viewPlant(plantId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int plantId, int? page)? viewSoilMoistureList,
    TResult? Function(int plantId)? viewPlant,
    TResult? Function(int plantId, List<SoilMoisture> soilMoistures, int? page)?
        viewPlantLoaded,
  }) {
    return viewPlant?.call(plantId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int plantId, int? page)? viewSoilMoistureList,
    TResult Function(int plantId)? viewPlant,
    TResult Function(int plantId, List<SoilMoisture> soilMoistures, int? page)?
        viewPlantLoaded,
    required TResult orElse(),
  }) {
    if (viewPlant != null) {
      return viewPlant(plantId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ViewSoilMoistureList value) viewSoilMoistureList,
    required TResult Function(_ViewPlant value) viewPlant,
    required TResult Function(_ViewPlantLoaded value) viewPlantLoaded,
  }) {
    return viewPlant(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ViewSoilMoistureList value)? viewSoilMoistureList,
    TResult? Function(_ViewPlant value)? viewPlant,
    TResult? Function(_ViewPlantLoaded value)? viewPlantLoaded,
  }) {
    return viewPlant?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ViewSoilMoistureList value)? viewSoilMoistureList,
    TResult Function(_ViewPlant value)? viewPlant,
    TResult Function(_ViewPlantLoaded value)? viewPlantLoaded,
    required TResult orElse(),
  }) {
    if (viewPlant != null) {
      return viewPlant(this);
    }
    return orElse();
  }
}

abstract class _ViewPlant implements SoilMoistureEvent {
  const factory _ViewPlant({required final int plantId}) = _$ViewPlantImpl;

  @override
  int get plantId;
  @override
  @JsonKey(ignore: true)
  _$$ViewPlantImplCopyWith<_$ViewPlantImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ViewPlantLoadedImplCopyWith<$Res>
    implements $SoilMoistureEventCopyWith<$Res> {
  factory _$$ViewPlantLoadedImplCopyWith(_$ViewPlantLoadedImpl value,
          $Res Function(_$ViewPlantLoadedImpl) then) =
      __$$ViewPlantLoadedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int plantId, List<SoilMoisture> soilMoistures, int? page});
}

/// @nodoc
class __$$ViewPlantLoadedImplCopyWithImpl<$Res>
    extends _$SoilMoistureEventCopyWithImpl<$Res, _$ViewPlantLoadedImpl>
    implements _$$ViewPlantLoadedImplCopyWith<$Res> {
  __$$ViewPlantLoadedImplCopyWithImpl(
      _$ViewPlantLoadedImpl _value, $Res Function(_$ViewPlantLoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plantId = null,
    Object? soilMoistures = null,
    Object? page = freezed,
  }) {
    return _then(_$ViewPlantLoadedImpl(
      plantId: null == plantId
          ? _value.plantId
          : plantId // ignore: cast_nullable_to_non_nullable
              as int,
      soilMoistures: null == soilMoistures
          ? _value._soilMoistures
          : soilMoistures // ignore: cast_nullable_to_non_nullable
              as List<SoilMoisture>,
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$ViewPlantLoadedImpl
    with DiagnosticableTreeMixin
    implements _ViewPlantLoaded {
  const _$ViewPlantLoadedImpl(
      {required this.plantId,
      required final List<SoilMoisture> soilMoistures,
      this.page})
      : _soilMoistures = soilMoistures;

  @override
  final int plantId;
  final List<SoilMoisture> _soilMoistures;
  @override
  List<SoilMoisture> get soilMoistures {
    if (_soilMoistures is EqualUnmodifiableListView) return _soilMoistures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_soilMoistures);
  }

  @override
  final int? page;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SoilMoistureEvent.viewPlantLoaded(plantId: $plantId, soilMoistures: $soilMoistures, page: $page)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SoilMoistureEvent.viewPlantLoaded'))
      ..add(DiagnosticsProperty('plantId', plantId))
      ..add(DiagnosticsProperty('soilMoistures', soilMoistures))
      ..add(DiagnosticsProperty('page', page));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ViewPlantLoadedImpl &&
            (identical(other.plantId, plantId) || other.plantId == plantId) &&
            const DeepCollectionEquality()
                .equals(other._soilMoistures, _soilMoistures) &&
            (identical(other.page, page) || other.page == page));
  }

  @override
  int get hashCode => Object.hash(runtimeType, plantId,
      const DeepCollectionEquality().hash(_soilMoistures), page);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ViewPlantLoadedImplCopyWith<_$ViewPlantLoadedImpl> get copyWith =>
      __$$ViewPlantLoadedImplCopyWithImpl<_$ViewPlantLoadedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int plantId, int? page) viewSoilMoistureList,
    required TResult Function(int plantId) viewPlant,
    required TResult Function(
            int plantId, List<SoilMoisture> soilMoistures, int? page)
        viewPlantLoaded,
  }) {
    return viewPlantLoaded(plantId, soilMoistures, page);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int plantId, int? page)? viewSoilMoistureList,
    TResult? Function(int plantId)? viewPlant,
    TResult? Function(int plantId, List<SoilMoisture> soilMoistures, int? page)?
        viewPlantLoaded,
  }) {
    return viewPlantLoaded?.call(plantId, soilMoistures, page);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int plantId, int? page)? viewSoilMoistureList,
    TResult Function(int plantId)? viewPlant,
    TResult Function(int plantId, List<SoilMoisture> soilMoistures, int? page)?
        viewPlantLoaded,
    required TResult orElse(),
  }) {
    if (viewPlantLoaded != null) {
      return viewPlantLoaded(plantId, soilMoistures, page);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ViewSoilMoistureList value) viewSoilMoistureList,
    required TResult Function(_ViewPlant value) viewPlant,
    required TResult Function(_ViewPlantLoaded value) viewPlantLoaded,
  }) {
    return viewPlantLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ViewSoilMoistureList value)? viewSoilMoistureList,
    TResult? Function(_ViewPlant value)? viewPlant,
    TResult? Function(_ViewPlantLoaded value)? viewPlantLoaded,
  }) {
    return viewPlantLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ViewSoilMoistureList value)? viewSoilMoistureList,
    TResult Function(_ViewPlant value)? viewPlant,
    TResult Function(_ViewPlantLoaded value)? viewPlantLoaded,
    required TResult orElse(),
  }) {
    if (viewPlantLoaded != null) {
      return viewPlantLoaded(this);
    }
    return orElse();
  }
}

abstract class _ViewPlantLoaded implements SoilMoistureEvent {
  const factory _ViewPlantLoaded(
      {required final int plantId,
      required final List<SoilMoisture> soilMoistures,
      final int? page}) = _$ViewPlantLoadedImpl;

  @override
  int get plantId;
  List<SoilMoisture> get soilMoistures;
  int? get page;
  @override
  @JsonKey(ignore: true)
  _$$ViewPlantLoadedImplCopyWith<_$ViewPlantLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$SoilMoistureState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(int plantId, List<SoilMoisture> soilMoistures,
            int page, bool hasReachedMax)
        loaded,
    required TResult Function(AppException error) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(int plantId, List<SoilMoisture> soilMoistures, int page,
            bool hasReachedMax)?
        loaded,
    TResult? Function(AppException error)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(int plantId, List<SoilMoisture> soilMoistures, int page,
            bool hasReachedMax)?
        loaded,
    TResult Function(AppException error)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SoilMoistureStateCopyWith<$Res> {
  factory $SoilMoistureStateCopyWith(
          SoilMoistureState value, $Res Function(SoilMoistureState) then) =
      _$SoilMoistureStateCopyWithImpl<$Res, SoilMoistureState>;
}

/// @nodoc
class _$SoilMoistureStateCopyWithImpl<$Res, $Val extends SoilMoistureState>
    implements $SoilMoistureStateCopyWith<$Res> {
  _$SoilMoistureStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$SoilMoistureStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$InitialImpl with DiagnosticableTreeMixin implements _Initial {
  const _$InitialImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SoilMoistureState.initial()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty('type', 'SoilMoistureState.initial'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(int plantId, List<SoilMoisture> soilMoistures,
            int page, bool hasReachedMax)
        loaded,
    required TResult Function(AppException error) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(int plantId, List<SoilMoisture> soilMoistures, int page,
            bool hasReachedMax)?
        loaded,
    TResult? Function(AppException error)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(int plantId, List<SoilMoisture> soilMoistures, int page,
            bool hasReachedMax)?
        loaded,
    TResult Function(AppException error)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements SoilMoistureState {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$SoilMoistureStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$LoadingImpl with DiagnosticableTreeMixin implements _Loading {
  const _$LoadingImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SoilMoistureState.loading()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty('type', 'SoilMoistureState.loading'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(int plantId, List<SoilMoisture> soilMoistures,
            int page, bool hasReachedMax)
        loaded,
    required TResult Function(AppException error) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(int plantId, List<SoilMoisture> soilMoistures, int page,
            bool hasReachedMax)?
        loaded,
    TResult? Function(AppException error)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(int plantId, List<SoilMoisture> soilMoistures, int page,
            bool hasReachedMax)?
        loaded,
    TResult Function(AppException error)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements SoilMoistureState {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$LoadedImplCopyWith<$Res> {
  factory _$$LoadedImplCopyWith(
          _$LoadedImpl value, $Res Function(_$LoadedImpl) then) =
      __$$LoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {int plantId,
      List<SoilMoisture> soilMoistures,
      int page,
      bool hasReachedMax});
}

/// @nodoc
class __$$LoadedImplCopyWithImpl<$Res>
    extends _$SoilMoistureStateCopyWithImpl<$Res, _$LoadedImpl>
    implements _$$LoadedImplCopyWith<$Res> {
  __$$LoadedImplCopyWithImpl(
      _$LoadedImpl _value, $Res Function(_$LoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plantId = null,
    Object? soilMoistures = null,
    Object? page = null,
    Object? hasReachedMax = null,
  }) {
    return _then(_$LoadedImpl(
      plantId: null == plantId
          ? _value.plantId
          : plantId // ignore: cast_nullable_to_non_nullable
              as int,
      soilMoistures: null == soilMoistures
          ? _value._soilMoistures
          : soilMoistures // ignore: cast_nullable_to_non_nullable
              as List<SoilMoisture>,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      hasReachedMax: null == hasReachedMax
          ? _value.hasReachedMax
          : hasReachedMax // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$LoadedImpl with DiagnosticableTreeMixin implements _Loaded {
  const _$LoadedImpl(
      {required this.plantId,
      required final List<SoilMoisture> soilMoistures,
      required this.page,
      required this.hasReachedMax})
      : _soilMoistures = soilMoistures;

  @override
  final int plantId;
  final List<SoilMoisture> _soilMoistures;
  @override
  List<SoilMoisture> get soilMoistures {
    if (_soilMoistures is EqualUnmodifiableListView) return _soilMoistures;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_soilMoistures);
  }

  @override
  final int page;
  @override
  final bool hasReachedMax;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SoilMoistureState.loaded(plantId: $plantId, soilMoistures: $soilMoistures, page: $page, hasReachedMax: $hasReachedMax)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SoilMoistureState.loaded'))
      ..add(DiagnosticsProperty('plantId', plantId))
      ..add(DiagnosticsProperty('soilMoistures', soilMoistures))
      ..add(DiagnosticsProperty('page', page))
      ..add(DiagnosticsProperty('hasReachedMax', hasReachedMax));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadedImpl &&
            (identical(other.plantId, plantId) || other.plantId == plantId) &&
            const DeepCollectionEquality()
                .equals(other._soilMoistures, _soilMoistures) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.hasReachedMax, hasReachedMax) ||
                other.hasReachedMax == hasReachedMax));
  }

  @override
  int get hashCode => Object.hash(runtimeType, plantId,
      const DeepCollectionEquality().hash(_soilMoistures), page, hasReachedMax);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      __$$LoadedImplCopyWithImpl<_$LoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(int plantId, List<SoilMoisture> soilMoistures,
            int page, bool hasReachedMax)
        loaded,
    required TResult Function(AppException error) error,
  }) {
    return loaded(plantId, soilMoistures, page, hasReachedMax);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(int plantId, List<SoilMoisture> soilMoistures, int page,
            bool hasReachedMax)?
        loaded,
    TResult? Function(AppException error)? error,
  }) {
    return loaded?.call(plantId, soilMoistures, page, hasReachedMax);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(int plantId, List<SoilMoisture> soilMoistures, int page,
            bool hasReachedMax)?
        loaded,
    TResult Function(AppException error)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(plantId, soilMoistures, page, hasReachedMax);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class _Loaded implements SoilMoistureState {
  const factory _Loaded(
      {required final int plantId,
      required final List<SoilMoisture> soilMoistures,
      required final int page,
      required final bool hasReachedMax}) = _$LoadedImpl;

  int get plantId;
  List<SoilMoisture> get soilMoistures;
  int get page;
  bool get hasReachedMax;
  @JsonKey(ignore: true)
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({AppException error});

  $AppExceptionCopyWith<$Res> get error;
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$SoilMoistureStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
  }) {
    return _then(_$ErrorImpl(
      error: null == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as AppException,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $AppExceptionCopyWith<$Res> get error {
    return $AppExceptionCopyWith<$Res>(_value.error, (value) {
      return _then(_value.copyWith(error: value));
    });
  }
}

/// @nodoc

class _$ErrorImpl with DiagnosticableTreeMixin implements _Error {
  const _$ErrorImpl({required this.error});

  @override
  final AppException error;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SoilMoistureState.error(error: $error)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SoilMoistureState.error'))
      ..add(DiagnosticsProperty('error', error));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(int plantId, List<SoilMoisture> soilMoistures,
            int page, bool hasReachedMax)
        loaded,
    required TResult Function(AppException error) error,
  }) {
    return error(this.error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(int plantId, List<SoilMoisture> soilMoistures, int page,
            bool hasReachedMax)?
        loaded,
    TResult? Function(AppException error)? error,
  }) {
    return error?.call(this.error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(int plantId, List<SoilMoisture> soilMoistures, int page,
            bool hasReachedMax)?
        loaded,
    TResult Function(AppException error)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this.error);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements SoilMoistureState {
  const factory _Error({required final AppException error}) = _$ErrorImpl;

  AppException get error;
  @JsonKey(ignore: true)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
