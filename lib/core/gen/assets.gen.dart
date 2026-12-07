// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/hadith_icn.svg
  SvgGenImage get hadithIcn => const SvgGenImage('assets/icons/hadith_icn.svg');

  /// File path: assets/icons/ic_hadeth.svg
  SvgGenImage get icHadeth => const SvgGenImage('assets/icons/ic_hadeth.svg');

  /// File path: assets/icons/ic_quran.svg
  SvgGenImage get icQuran => const SvgGenImage('assets/icons/ic_quran.svg');

  /// File path: assets/icons/ic_radio.svg
  SvgGenImage get icRadio => const SvgGenImage('assets/icons/ic_radio.svg');

  /// File path: assets/icons/ic_sebha.svg
  SvgGenImage get icSebha => const SvgGenImage('assets/icons/ic_sebha.svg');

  /// File path: assets/icons/ic_time.svg
  SvgGenImage get icTime => const SvgGenImage('assets/icons/ic_time.svg');

  /// File path: assets/icons/img_sur_number_frame.png
  AssetGenImage get imgSurNumberFrame =>
      const AssetGenImage('assets/icons/img_sur_number_frame.png');

  /// File path: assets/icons/quran_icn.svg
  SvgGenImage get quranIcn => const SvgGenImage('assets/icons/quran_icn.svg');

  /// File path: assets/icons/radio_icn.svg
  SvgGenImage get radioIcn => const SvgGenImage('assets/icons/radio_icn.svg');

  /// File path: assets/icons/sebha_icn.svg
  SvgGenImage get sebhaIcn => const SvgGenImage('assets/icons/sebha_icn.svg');

  /// File path: assets/icons/time_icn.svg
  SvgGenImage get timeIcn => const SvgGenImage('assets/icons/time_icn.svg');

  /// List of all assets
  List<dynamic> get values => [
    hadithIcn,
    icHadeth,
    icQuran,
    icRadio,
    icSebha,
    icTime,
    imgSurNumberFrame,
    quranIcn,
    radioIcn,
    sebhaIcn,
    timeIcn,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/Glow.png
  AssetGenImage get glow => const AssetGenImage('assets/images/Glow.png');

  /// File path: assets/images/Mosque.png
  AssetGenImage get mosque => const AssetGenImage('assets/images/Mosque.png');

  /// File path: assets/images/SebhaBody.png
  AssetGenImage get sebhaBody =>
      const AssetGenImage('assets/images/SebhaBody.png');

  /// File path: assets/images/ShapeLeft.png
  AssetGenImage get shapeLeft =>
      const AssetGenImage('assets/images/ShapeLeft.png');

  /// File path: assets/images/ShapeRight.png
  AssetGenImage get shapeRight =>
      const AssetGenImage('assets/images/ShapeRight.png');

  /// File path: assets/images/backgroundTasbeeh.png
  AssetGenImage get backgroundTasbeeh =>
      const AssetGenImage('assets/images/backgroundTasbeeh.png');

  /// File path: assets/images/background_splash.png
  AssetGenImage get backgroundSplash =>
      const AssetGenImage('assets/images/background_splash.png');

  /// File path: assets/images/dua.png
  AssetGenImage get dua => const AssetGenImage('assets/images/dua.png');

  /// File path: assets/images/headSebha.png
  AssetGenImage get headSebha =>
      const AssetGenImage('assets/images/headSebha.png');

  /// File path: assets/images/header_img.png
  AssetGenImage get headerImg =>
      const AssetGenImage('assets/images/header_img.png');

  /// File path: assets/images/islami.png
  AssetGenImage get islami => const AssetGenImage('assets/images/islami.png');

  /// File path: assets/images/kaaba.png
  AssetGenImage get kaaba => const AssetGenImage('assets/images/kaaba.png');

  /// File path: assets/images/most_recent_img.png
  AssetGenImage get mostRecentImg =>
      const AssetGenImage('assets/images/most_recent_img.png');

  /// File path: assets/images/quran.png
  AssetGenImage get quran => const AssetGenImage('assets/images/quran.png');

  /// File path: assets/images/quran_background_img.png
  AssetGenImage get quranBackgroundImg =>
      const AssetGenImage('assets/images/quran_background_img.png');

  /// File path: assets/images/radio.png
  AssetGenImage get radio => const AssetGenImage('assets/images/radio.png');

  /// File path: assets/images/splash_logo.svg
  SvgGenImage get splashLogo =>
      const SvgGenImage('assets/images/splash_logo.svg');

  /// File path: assets/images/welcome.png
  AssetGenImage get welcome => const AssetGenImage('assets/images/welcome.png');

  /// List of all assets
  List<dynamic> get values => [
    glow,
    mosque,
    sebhaBody,
    shapeLeft,
    shapeRight,
    backgroundTasbeeh,
    backgroundSplash,
    dua,
    headSebha,
    headerImg,
    islami,
    kaaba,
    mostRecentImg,
    quran,
    quranBackgroundImg,
    radio,
    splashLogo,
    welcome,
  ];
}

abstract final class Assets {
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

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
    FilterQuality filterQuality = FilterQuality.medium,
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

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
