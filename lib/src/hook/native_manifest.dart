// Copyright (c) 2026 the libtailcat Dart package authors.
// SPDX-License-Identifier: BSD-3-Clause

/// Pinned prebuilt native artifacts, rewritten by `tool/update_manifest.dart`.
library;

/// `native-<commit>-<n>`; empty until a native release is pinned.
const nativeReleaseTag = 'native-7dda98775372-1';

/// Base URL of GitHub release downloads.
const nativeReleaseBaseUrl =
    'https://github.com/cuplivo/libtailcat/releases/download';

/// SHA-256 (hex) by `NativeTarget.artifactFileName`. Generated; don't edit.
const nativeArtifacts = <String, String>{
  'libtailcat-macos-arm64.dylib':
      'fdb39bc0307a8f27a3e5d07735a8b4f5a92783c7e8c1e9532458bedf98095de7',
  'libtailcat-macos-x64.dylib':
      '6b66ac53c36742d1f1ee58ac896f296a4a8045901cc33fabeff51c608dd5e87c',
  'libtailcat-ios-arm64-iphoneos.dylib':
      '0b821c7de639c73daaacd679e69f457ae524f4a6732efb34308bb24723c44924',
  'libtailcat-ios-arm64-iphonesimulator.dylib':
      'ae62ad47aa28bb2669a5fa485a40a39d91c54a2420a8124b3944fd2e6ef68f76',
  'libtailcat-ios-x64-iphonesimulator.dylib':
      'a60c7e22627c44a988c91e878e3efbd1b1a7f78aa791a05cfc49ae140d02396b',
  'libtailcat-linux-x64.so':
      '24c21c90d6ab539d2876954dfd2f7202baed562ea44da16ce26a3f23071f7b9f',
  'libtailcat-linux-arm64.so':
      'eef3070f44dd86d8852c9a08f30f70b7d1c3a30bd364313e4cce2f5d1dac093a',
  'libtailcat-windows-x64.dll':
      '52b48947ecbb57a557affeaeb2a7c84db5a7f2242550691514cb93cd22956fda',
  'libtailcat-android-arm64.so':
      'cb38c5471270b4bd946b0b632ea5a58b70443ab381b46dbb118846344a87e5fc',
  'libtailcat-android-x64.so':
      'bfc30fa09d060868688a078e832515ee99c9a17736d61dc76407e8d280640c3b',
  'libtailcat-android-arm.so':
      'd28be522b553f7c421e28c314bb688ef7474e306790f38c881206d51fa3aa71a',
};

/// The prebuilt artifacts of one native release.
final class NativeManifest {
  /// Creates a manifest.
  const NativeManifest({
    required this.releaseTag,
    required this.baseUrl,
    required this.artifacts,
  });

  /// The release this package version pins.
  static const pinned = NativeManifest(
    releaseTag: nativeReleaseTag,
    baseUrl: nativeReleaseBaseUrl,
    artifacts: nativeArtifacts,
  );

  /// Release tag holding the libraries; empty when none is pinned.
  final String releaseTag;

  /// URL the release tags hang under.
  final String baseUrl;

  /// SHA-256 (hex) by artifact file name.
  final Map<String, String> artifacts;

  /// The pinned SHA-256 of [artifactFileName], or `null`.
  String? sha256Of(String artifactFileName) => artifacts[artifactFileName];

  /// Download URL of [artifactFileName], or `null`.
  Uri? urlOf(String artifactFileName) => artifacts.containsKey(artifactFileName)
      ? Uri.parse('$baseUrl/$releaseTag/$artifactFileName')
      : null;
}
