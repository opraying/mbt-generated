///|
/// Represents a PixelCopy request.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request>
/// java: android.view.PixelCopy$Request
pub struct PixelCopy_Request(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PixelCopy_Request with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PixelCopy_Request with fn from_jobject(obj) {
  PixelCopy_Request(obj)
}

///|
pub impl @JniRuntime.JavaObject for PixelCopy_Request with fn static_class_name() {
  Some(b"android/view/PixelCopy$Request")
}

///|
pub impl Eq for PixelCopy_Request with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PixelCopy_Request with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PixelCopy_Request with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PixelCopy_Request with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PixelCopy_Request with Eq::{equal, not_equal}

///|
pub extend PixelCopy_Request with Hash::{hash_combine, hash}

///|
pub extend PixelCopy_Request with Show::{output, to_string}

///|
pub impl @debug.Debug for PixelCopy_Request with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PixelCopy_Request",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PixelCopy_Request with @debug.Debug::{to_repr}

///|
pub(open) trait IsPixelCopy_Request {
  fn as_pixel_copy_request(Self) -> PixelCopy_Request
}

///|
pub impl IsPixelCopy_Request for PixelCopy_Request with fn as_pixel_copy_request(
  self,
) {
  self
}

///|
pub extend PixelCopy_Request with IsPixelCopy_Request::{as_pixel_copy_request}

///|
pub impl @JavaLang.IsObject for PixelCopy_Request with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PixelCopy_Request with @JavaLang.IsObject::{as_object}

///|
let m_pixel_copy_request__destination_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Request", b"getDestinationBitmap", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request#getDestinationBitmap()>
pub fn PixelCopy_Request::destination_bitmap(
  self : PixelCopy_Request,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_pixel_copy_request__destination_bitmap.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn PixelCopy_Request::destination_bitmap_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_pixel_copy_request__source_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$Request", b"getSourceRect", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.Request#getSourceRect()>
pub fn PixelCopy_Request::source_rect(
  self : PixelCopy_Request,
) -> @AndroidGraphics.Rect? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_pixel_copy_request__source_rect.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
pub fn PixelCopy_Request::source_rect_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] PixelCopy_Request::cast(
  obj : T,
) -> PixelCopy_Request? {
  @JniRuntime.cast(obj.as_jobject())
}
