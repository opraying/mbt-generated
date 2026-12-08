///|
/// Contains the result of a PixelCopy request
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Result>
/// java: android.view.PixelCopy$Result
pub struct PixelCopy_Result(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PixelCopy_Result with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PixelCopy_Result with fn from_jobject(obj) {
  PixelCopy_Result(obj)
}

///|
pub impl @JniRuntime.JavaObject for PixelCopy_Result with fn static_class_name() {
  Some(b"android/view/PixelCopy$Result")
}

///|
pub impl Eq for PixelCopy_Result with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PixelCopy_Result with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PixelCopy_Result with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PixelCopy_Result with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PixelCopy_Result with Eq::{equal, not_equal}

///|
pub extend PixelCopy_Result with Hash::{hash_combine, hash}

///|
pub extend PixelCopy_Result with Show::{output, to_string}

///|
pub impl @debug.Debug for PixelCopy_Result with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PixelCopy_Result",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PixelCopy_Result with @debug.Debug::{to_repr}

///|
pub(open) trait IsPixelCopy_Result {
  fn as_pixel_copy_result(Self) -> PixelCopy_Result
}

///|
pub impl IsPixelCopy_Result for PixelCopy_Result with fn as_pixel_copy_result(
  self,
) {
  self
}

///|
pub extend PixelCopy_Result with IsPixelCopy_Result::{as_pixel_copy_result}

///|
pub impl @JavaLang.IsObject for PixelCopy_Result with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PixelCopy_Result with @JavaLang.IsObject::{as_object}

///|
let m_pixel_copy_result__bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Result", b"getBitmap", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// If the PixelCopy `Request` was given a destination bitmap with `Request.Builder#setDestinationBitmap(Bitmap)` then the returned bitmap will be the same as the one given.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Result#getBitmap()>
pub fn PixelCopy_Result::bitmap(
  self : PixelCopy_Result,
) -> @AndroidGraphics.Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_pixel_copy_result__bitmap.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
pub fn PixelCopy_Result::bitmap_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_pixel_copy_result__status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Result", b"getStatus", b"()I", false,
)

///|
/// Returns the status of the copy request.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Result#getStatus()>
pub fn PixelCopy_Result::status(
  self : PixelCopy_Result,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_pixel_copy_result__status.invoke_i32_0(self.0)
  value
}

///|
pub fn PixelCopy_Result::status_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] PixelCopy_Result::cast(
  obj : T,
) -> PixelCopy_Result? {
  @JniRuntime.cast(obj.as_jobject())
}
