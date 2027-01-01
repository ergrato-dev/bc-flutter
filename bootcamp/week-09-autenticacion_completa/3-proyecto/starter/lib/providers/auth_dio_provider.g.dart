// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_dio_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Sin interceptor: para iniciar sesión y renovarla, que no llevan token de acceso.

@ProviderFor(authDio)
final authDioProvider = AuthDioProvider._();

/// Sin interceptor: para iniciar sesión y renovarla, que no llevan token de acceso.

final class AuthDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Sin interceptor: para iniciar sesión y renovarla, que no llevan token de acceso.
  AuthDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return authDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$authDioHash() => r'7c35fbf16f5d687706f46818f93bfd64b9f2205a';

/// Con [AuthInterceptor]: para los endpoints que exigen sesión, como `/auth/me`.

@ProviderFor(sessionDio)
final sessionDioProvider = SessionDioProvider._();

/// Con [AuthInterceptor]: para los endpoints que exigen sesión, como `/auth/me`.

final class SessionDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Con [AuthInterceptor]: para los endpoints que exigen sesión, como `/auth/me`.
  SessionDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return sessionDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$sessionDioHash() => r'ff65dfa1af021a36f7a18836c87918fcb6e7b86c';
