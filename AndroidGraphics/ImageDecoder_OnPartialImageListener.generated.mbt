///|
/// Interface for inspecting a `DecodeException DecodeException` and potentially preventing it from being thrown.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.OnPartialImageListener>
/// java: android.graphics.ImageDecoder$OnPartialImageListener
pub struct ImageDecoder_OnPartialImageListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_OnPartialImageListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_OnPartialImageListener with fn from_jobject(
  obj,
) {
  ImageDecoder_OnPartialImageListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder_OnPartialImageListener with fn static_class_name() {
  Some(b"android/graphics/ImageDecoder$OnPartialImageListener")
}

///|
pub impl Eq for ImageDecoder_OnPartialImageListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageDecoder_OnPartialImageListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageDecoder_OnPartialImageListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageDecoder_OnPartialImageListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageDecoder_OnPartialImageListener with Eq::{equal, not_equal}

///|
pub extend ImageDecoder_OnPartialImageListener with Hash::{hash_combine, hash}

///|
pub extend ImageDecoder_OnPartialImageListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageDecoder_OnPartialImageListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ImageDecoder_OnPartialImageListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageDecoder_OnPartialImageListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageDecoder_OnPartialImageListener {
  fn as_image_decoder_on_partial_image_listener(Self) -> ImageDecoder_OnPartialImageListener
}

///|
pub impl IsImageDecoder_OnPartialImageListener for ImageDecoder_OnPartialImageListener with fn as_image_decoder_on_partial_image_listener(
  self,
) {
  self
}

///|
pub extend ImageDecoder_OnPartialImageListener with IsImageDecoder_OnPartialImageListener::{
  as_image_decoder_on_partial_image_listener,
}

///|
pub impl @JavaLang.IsObject for ImageDecoder_OnPartialImageListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageDecoder_OnPartialImageListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_image_decoder_on_partial_image_listener__on_partial_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder$OnPartialImageListener", b"onPartialImage", b"(Landroid/graphics/ImageDecoder$DecodeException;)Z",
  false,
)

///|
/// Called by `ImageDecoder` when there is only a partial image to display.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder.OnPartialImageListener#onPartialImage(android.graphics.ImageDecoder.DecodeException)>
pub fn[T : IsImageDecoder_DecodeException] ImageDecoder_OnPartialImageListener::on_partial_image(
  self : ImageDecoder_OnPartialImageListener,
  exception : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder_on_partial_image_listener__on_partial_image.invoke_bool_obj(
    self.0,
    exception.as_image_decoder_decode_exception().as_jobject(),
  )
  value
}

///|
pub fn ImageDecoder_OnPartialImageListener::on_partial_image_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageDecoder_OnPartialImageListener::cast(
  obj : T,
) -> ImageDecoder_OnPartialImageListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.graphics.ImageDecoder$OnPartialImageListener.onPartialImage`.
pub fn ImageDecoder_OnPartialImageListener::implement(
  on_partial_image : (ImageDecoder_DecodeException) -> Bool raise?,
) -> ImageDecoder_OnPartialImageListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/graphics/ImageDecoder$OnPartialImageListener"],
    (__sig, __args) => {
      if __sig ==
        "onPartialImage(Landroid/graphics/ImageDecoder$DecodeException;)Z" &&
        __args.length() >= 1 {
        let __a0 : ImageDecoder_DecodeException = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            ImageDecoder_DecodeException::from_jobject(
              @JniRuntime.null_object(),
            )
          }
          Some(obj) => ImageDecoder_DecodeException::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_partial_image(__a0)))
      } else {
        None
      }
    },
  )
  ImageDecoder_OnPartialImageListener::from_jobject(__proxy)
}
