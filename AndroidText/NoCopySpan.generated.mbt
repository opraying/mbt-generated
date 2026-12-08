///|
/// This interface should be added to a span object that should not be copied into a new Spanned when performing a slice or copy operation on the original Spanned it was placed in.
/// Docs: <https://developer.android.com/reference/android/text/NoCopySpan>
/// java: android.text.NoCopySpan
pub struct NoCopySpan(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoCopySpan with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoCopySpan with fn from_jobject(obj) {
  NoCopySpan(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoCopySpan with fn static_class_name() {
  Some(b"android/text/NoCopySpan")
}

///|
pub impl Eq for NoCopySpan with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoCopySpan with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoCopySpan with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoCopySpan with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoCopySpan with Eq::{equal, not_equal}

///|
pub extend NoCopySpan with Hash::{hash_combine, hash}

///|
pub extend NoCopySpan with Show::{output, to_string}

///|
pub impl @debug.Debug for NoCopySpan with fn to_repr(self) {
  @debug.Repr::opaque_("NoCopySpan", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NoCopySpan with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoCopySpan {
  fn as_no_copy_span(Self) -> NoCopySpan
}

///|
pub impl IsNoCopySpan for NoCopySpan with fn as_no_copy_span(self) {
  self
}

///|
pub extend NoCopySpan with IsNoCopySpan::{as_no_copy_span}

///|
pub impl @JavaLang.IsObject for NoCopySpan with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoCopySpan with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] NoCopySpan::cast(obj : T) -> NoCopySpan? {
  @JniRuntime.cast(obj.as_jobject())
}
