///|
/// Interface for changing the default settings of a decode.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.OnHeaderDecodedListener>
/// java: android.graphics.ImageDecoder$OnHeaderDecodedListener
pub struct ImageDecoder_OnHeaderDecodedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_OnHeaderDecodedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_OnHeaderDecodedListener with fn from_jobject(
  obj,
) {
  ImageDecoder_OnHeaderDecodedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_OnHeaderDecodedListener with fn static_class_name() {
  Some(b"android/graphics/ImageDecoder$OnHeaderDecodedListener")
}

///|
pub impl Eq for ImageDecoder_OnHeaderDecodedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageDecoder_OnHeaderDecodedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageDecoder_OnHeaderDecodedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageDecoder_OnHeaderDecodedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageDecoder_OnHeaderDecodedListener with Eq::{equal, not_equal}

///|
pub extend ImageDecoder_OnHeaderDecodedListener with Hash::{hash_combine, hash}

///|
pub extend ImageDecoder_OnHeaderDecodedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageDecoder_OnHeaderDecodedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ImageDecoder_OnHeaderDecodedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageDecoder_OnHeaderDecodedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageDecoder_OnHeaderDecodedListener {
  fn as_image_decoder_on_header_decoded_listener(Self) -> ImageDecoder_OnHeaderDecodedListener
}

///|
pub impl IsImageDecoder_OnHeaderDecodedListener for ImageDecoder_OnHeaderDecodedListener with fn as_image_decoder_on_header_decoded_listener(
  self,
) {
  self
}

///|
pub extend ImageDecoder_OnHeaderDecodedListener with IsImageDecoder_OnHeaderDecodedListener::{
  as_image_decoder_on_header_decoded_listener,
}

///|
pub impl @JavaLang.IsObject for ImageDecoder_OnHeaderDecodedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageDecoder_OnHeaderDecodedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_image_decoder_on_header_decoded_listener__on_header_decoded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder$OnHeaderDecodedListener", b"onHeaderDecoded", b"(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V",
  false,
)

///|
/// Called by `ImageDecoder` when the header has been decoded and the image size is known.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.OnHeaderDecodedListener#onHeaderDecoded(android.graphics.ImageDecoder,%20android.graphics.ImageDecoder.ImageInfo,%20android.graphics.ImageDecoder.Source)>
pub fn[
  T0 : IsImageDecoder,
  T1 : IsImageDecoder_ImageInfo,
  T2 : IsImageDecoder_Source,
] ImageDecoder_OnHeaderDecodedListener::on_header_decoded(
  self : ImageDecoder_OnHeaderDecodedListener,
  decoder : T0,
  info : T1,
  source : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_image_decoder_on_header_decoded_listener__on_header_decoded.borrow_args(
    3,
  )
  let held0 = decoder.as_image_decoder().as_jobject()
  args.set_obj(0, held0)
  let held1 = info.as_image_decoder_image_info().as_jobject()
  args.set_obj(1, held1)
  let held2 = source.as_image_decoder_source().as_jobject()
  args.set_obj(2, held2)
  m_image_decoder_on_header_decoded_listener__on_header_decoded.invoke_void(
    self.0,
    args,
  )
  m_image_decoder_on_header_decoded_listener__on_header_decoded.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn ImageDecoder_OnHeaderDecodedListener::on_header_decoded_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageDecoder_OnHeaderDecodedListener::cast(
  obj : T,
) -> ImageDecoder_OnHeaderDecodedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.graphics.ImageDecoder$OnHeaderDecodedListener.onHeaderDecoded`.
pub fn ImageDecoder_OnHeaderDecodedListener::implement(
  on_header_decoded : (
    ImageDecoder,
    ImageDecoder_ImageInfo,
    ImageDecoder_Source,
  ) -> Unit raise?,
) -> ImageDecoder_OnHeaderDecodedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/graphics/ImageDecoder$OnHeaderDecodedListener"],
    (__sig, __args) => {
      if __sig ==
        "onHeaderDecoded(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V" &&
        __args.length() >= 3 {
        let __a0 : ImageDecoder = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            ImageDecoder::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => ImageDecoder::from_jobject(obj)
        }
        let __a1 : ImageDecoder_ImageInfo = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            ImageDecoder_ImageInfo::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => ImageDecoder_ImageInfo::from_jobject(obj)
        }
        let __a2 : ImageDecoder_Source = match __args[2] {
          None => {
            @JniRuntime.abort_null()
            ImageDecoder_Source::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => ImageDecoder_Source::from_jobject(obj)
        }
        on_header_decoded(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  ImageDecoder_OnHeaderDecodedListener::from_jobject(__proxy)
}
