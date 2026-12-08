///|
/// Information about an encoded image.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.ImageInfo>
/// java: android.graphics.ImageDecoder$ImageInfo
pub struct ImageDecoder_ImageInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_ImageInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_ImageInfo with fn from_jobject(
  obj,
) {
  ImageDecoder_ImageInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_ImageInfo with fn static_class_name() {
  Some(b"android/graphics/ImageDecoder$ImageInfo")
}

///|
pub impl Eq for ImageDecoder_ImageInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageDecoder_ImageInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageDecoder_ImageInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageDecoder_ImageInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageDecoder_ImageInfo with Eq::{equal, not_equal}

///|
pub extend ImageDecoder_ImageInfo with Hash::{hash_combine, hash}

///|
pub extend ImageDecoder_ImageInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageDecoder_ImageInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImageDecoder_ImageInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageDecoder_ImageInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageDecoder_ImageInfo {
  fn as_image_decoder_image_info(Self) -> ImageDecoder_ImageInfo
}

///|
pub impl IsImageDecoder_ImageInfo for ImageDecoder_ImageInfo with fn as_image_decoder_image_info(
  self,
) {
  self
}

///|
pub extend ImageDecoder_ImageInfo with IsImageDecoder_ImageInfo::{
  as_image_decoder_image_info,
}

///|
pub impl @JavaLang.IsObject for ImageDecoder_ImageInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageDecoder_ImageInfo with @JavaLang.IsObject::{as_object}

///|
let m_image_decoder_image_info__color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder$ImageInfo", b"getColorSpace", b"()Landroid/graphics/ColorSpace;",
  false,
)

///|
/// If known, the color space the decoded bitmap will have.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.ImageInfo#getColorSpace()>
pub fn ImageDecoder_ImageInfo::color_space(
  self : ImageDecoder_ImageInfo,
) -> ColorSpace? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder_image_info__color_space.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorSpace::from_jobject(obj))
  }
}

///|
pub fn ImageDecoder_ImageInfo::color_space_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder_image_info__is_animated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder$ImageInfo", b"isAnimated", b"()Z", false,
)

///|
/// Whether the image is animated.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.ImageInfo#isAnimated()>
pub fn ImageDecoder_ImageInfo::is_animated(
  self : ImageDecoder_ImageInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder_image_info__is_animated.invoke_bool_0(self.0)
  value
}

///|
pub fn ImageDecoder_ImageInfo::is_animated_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder_image_info__mime_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder$ImageInfo", b"getMimeType", b"()Ljava/lang/String;",
  false,
)

///|
/// The mimeType of the image.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.ImageInfo#getMimeType()>
pub fn ImageDecoder_ImageInfo::mime_type(
  self : ImageDecoder_ImageInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder_image_info__mime_type.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn ImageDecoder_ImageInfo::mime_type_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder_image_info__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder$ImageInfo", b"getSize", b"()Landroid/util/Size;",
  false,
)

///|
/// Size of the image, without scaling or cropping.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.ImageInfo#getSize()>
pub fn ImageDecoder_ImageInfo::size(
  self : ImageDecoder_ImageInfo,
) -> @AndroidUtil.Size raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder_image_info__size.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.Size::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.Size::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder_ImageInfo::size_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageDecoder_ImageInfo::cast(
  obj : T,
) -> ImageDecoder_ImageInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
