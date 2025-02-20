/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsImageGen {
  const $AssetsImageGen();

  /// File path: assets/illustration.png
  AssetGenImage get illustration =>
      const AssetGenImage('assets/illustation.png');

  /// File path: assets/illustration1.png
  AssetGenImage get illustration1 =>
      const AssetGenImage('assets/illustation1.png');

  /// File path: assets/illustration2.png
  AssetGenImage get illustration2 =>
      const AssetGenImage('assets/illustation2.png');

  /// File path: assets/illustration3.png
  AssetGenImage get illustration3 =>
      const AssetGenImage('assets/illustation3.png');

  /// File path: assets/illustration3.png
  AssetGenImage get google => const AssetGenImage('assets/google.png');

  /// File path: assets/icon.png
  AssetGenImage get icon => const AssetGenImage('assets/icon.png');

  /// File path: assets/cle.png
  AssetGenImage get cle => const AssetGenImage('assets/cle.png');

  /// File path: assets/loginPhoto.png
  AssetGenImage get loginPhoto => const AssetGenImage('assets/loginPhoto.png');

  /// File path: assets/enveloppe.png
  AssetGenImage get enveloppe => const AssetGenImage('assets/enveloppe.png');

/// File path: assets/succes.png
  AssetGenImage get succes => const AssetGenImage('assets/succes.png');

  /// File path: assets/successful.png
  AssetGenImage get successful => const AssetGenImage('assets/successfull.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        illustration,
        illustration1,
        illustration2,
        illustration3,
        google,
        icon,
        cle,
        loginPhoto,
        enveloppe,
        succes,
        successful
      ];
}

class Assets {
  Assets._();

  static const $AssetsImageGen image = $AssetsImageGen();

  static var loginPhoto;
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.low,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
