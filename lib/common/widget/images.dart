import 'package:lpr_driver/lpr_driver.dart';

class SvgAsset extends StatelessWidget {
  final String imagePath;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit? fit;
  final double? borderRadius;
  final Alignment? alignment;

  const SvgAsset({
    super.key,
    required this.imagePath,
    this.height,
    this.width,
    this.color,
    this.fit,
    this.borderRadius,
    this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 0),
      child: SvgPicture.asset(
        imagePath,
        height: height,
        width: width,
        fit: fit ?? BoxFit.contain,
        alignment: alignment ?? Alignment.center,
        colorFilter: color == null
            ? null
            : ColorFilter.mode(color!, BlendMode.srcIn),
      ),
    );
  }
}

class SvgNetwork extends StatelessWidget {
  final String? url;
  final double? height;
  final double? width;
  final double? loadingHeight;
  final double? loadingWidth;
  final Color? color;
  final BoxFit? fit;
  final double? borderRadius;
  final Alignment? alignment;
  final Widget? errorWidget;

  const SvgNetwork({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.loadingHeight,
    this.loadingWidth,
    this.color,
    this.fit,
    this.borderRadius,
    this.alignment,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 0),
      child: url == null
          ? _errorWidgetBox()
          : SvgPicture.network(
              url.toString(),
              height: height,
              width: width,
              fit: fit ?? BoxFit.contain,
              alignment: alignment ?? Alignment.center,
              placeholderBuilder: (con) {
                return CustomShimmer(
                  height: loadingHeight ?? height,
                  width: loadingWidth ?? width,
                );
              },
              colorFilter: color == null
                  ? null
                  : ColorFilter.mode(color!, BlendMode.srcIn),
            ),
    );
  }

  Widget _errorWidgetBox() {
    if (errorWidget != null) {
      return errorWidget!;
    }
    return Container(
      height: height,
      width: width,
      color: ColorRes.white,
      padding: EdgeInsets.all(5.pw),
      child: Image.asset(
        AssetRes.appLogo,
        height: height,
        width: width,
        // fit: BoxFit.,
      ),
    );
  }
}

class AssetsImg extends StatelessWidget {
  final String imagePath;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit? fit;
  final double? borderRadius;

  const AssetsImg({
    super.key,
    required this.imagePath,
    this.height,
    this.width,
    this.color,
    this.fit,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 0),
      child: Image.asset(
        imagePath,
        height: height,
        width: width,
        fit: fit ?? BoxFit.contain,
        color: color,
      ),
    );
  }
}

class CachedImage extends StatelessWidget {
  final String? url;
  final double? height;
  final double? width;
  final int? cachedHeight;
  final int? cachedWidth;
  final double? loadingHeight;
  final double? loadingWidth;
  final BoxFit? fit;
  final double? borderRadius;
  final Widget? errorWidget;
  final bool skipBaseUrl;
  final ProgressIndicatorBuilder? progressIndicatorBuilder;

  const CachedImage(
    this.url, {
    super.key,
    this.height,
    this.width,
    this.cachedHeight,
    this.cachedWidth,
    this.loadingHeight,
    this.loadingWidth,
    this.fit,
    this.borderRadius,
    this.errorWidget,
    this.skipBaseUrl = false,
    this.progressIndicatorBuilder,
  });

  @override
  Widget build(BuildContext context) {
    String updatedUrl = "";
    if (skipBaseUrl) {
      updatedUrl = url.toString();
    } else {
      updatedUrl =
          "https://wsrv.nl/?"
          "url=https://eu2.contabostorage.com/eabb361130e04e0c98e8b88a22721601:bb2/$url"
          "&width=${cachedWidth ?? 384}"
          "&quality=75"
          "&height=${cachedHeight ?? 300}"
          "&output=webp";
    }
    debugPrint("Cached image => $updatedUrl");
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 0),
      child: url == null
          ? _errorWidgetBox()
          : CachedNetworkImage(
              imageUrl: updatedUrl,
              /* imageUrl:
                  skipBaseUrl ? url.toString() : "${EndPoints.baseUrl}$url",*/
              height: height,
              width: width,
              fit: fit ?? BoxFit.cover,
              errorWidget: (con, str, obj) {
                return _errorWidgetBox();
              },
              progressIndicatorBuilder:
                  progressIndicatorBuilder ??
                  (con, str, progress) {
                    return CustomShimmer(
                      height: loadingHeight ?? height,
                      width: loadingWidth ?? width,
                    );
                  },
            ),
    );
  }

  Widget _errorWidgetBox() {
    if (errorWidget != null) {
      return errorWidget!;
    }
    return Container(
      height: height,
      width: width,
      color: ColorRes.white,
      padding: EdgeInsets.all(5.pw),
      child: Image.asset(
        AssetRes.appLogo,
        height: height,
        width: width,
        // fit: BoxFit.,
      ),
    );
  }
}
