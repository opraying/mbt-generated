///|
/// A class that represents of the highlight of the text.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Highlights>
/// java: android.text.Highlights
pub struct Highlights(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Highlights with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Highlights with fn from_jobject(obj) {
  Highlights(obj)
}

///|
pub impl @JniRuntime.JavaObject for Highlights with fn static_class_name() {
  Some(b"android/text/Highlights")
}

///|
pub impl Eq for Highlights with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Highlights with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Highlights with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Highlights with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Highlights with Eq::{equal, not_equal}

///|
pub extend Highlights with Hash::{hash_combine, hash}

///|
pub extend Highlights with Show::{output, to_string}

///|
pub impl @debug.Debug for Highlights with fn to_repr(self) {
  @debug.Repr::opaque_("Highlights", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Highlights with @debug.Debug::{to_repr}

///|
pub(open) trait IsHighlights {
  fn as_highlights(Self) -> Highlights
}

///|
pub impl IsHighlights for Highlights with fn as_highlights(self) {
  self
}

///|
pub extend Highlights with IsHighlights::{as_highlights}

///|
pub impl @JavaLang.IsObject for Highlights with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Highlights with @JavaLang.IsObject::{as_object}

///|
let m_highlights__get_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Highlights", b"getPaint", b"(I)Landroid/graphics/Paint;", false,
)

///|
/// Returns a paint used for the i-th highlight.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Highlights#getPaint(int)>
pub fn Highlights::get_paint(
  self : Highlights,
  index : Int32,
) -> @AndroidGraphics.Paint raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_highlights__get_paint.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Paint::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Paint::from_jobject(obj)
  }
}

///|
pub fn Highlights::get_paint_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_highlights__get_ranges : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Highlights", b"getRanges", b"(I)[I", false,
)

///|
/// Returns ranges of the i-th highlight.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Highlights#getRanges(int)>
pub fn Highlights::get_ranges(
  self : Highlights,
  index : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_highlights__get_ranges.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn Highlights::get_ranges_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_highlights__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Highlights", b"getSize", b"()I", false,
)

///|
/// Returns the number of highlight.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Highlights#getSize()>
pub fn Highlights::size(self : Highlights) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_highlights__size.invoke_i32_0(self.0)
  value
}

///|
pub fn Highlights::size_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Highlights::cast(obj : T) -> Highlights? {
  @JniRuntime.cast(obj.as_jobject())
}
