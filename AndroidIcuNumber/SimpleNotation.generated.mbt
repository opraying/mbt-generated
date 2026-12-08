///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/SimpleNotation>
/// java: android.icu.number.SimpleNotation
pub struct SimpleNotation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleNotation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleNotation with fn from_jobject(obj) {
  SimpleNotation(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleNotation with fn static_class_name() {
  Some(b"android/icu/number/SimpleNotation")
}

///|
pub impl Eq for SimpleNotation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleNotation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleNotation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleNotation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleNotation with Eq::{equal, not_equal}

///|
pub extend SimpleNotation with Hash::{hash_combine, hash}

///|
pub extend SimpleNotation with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleNotation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleNotation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleNotation with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleNotation {
  fn as_simple_notation(Self) -> SimpleNotation
}

///|
pub impl IsSimpleNotation for SimpleNotation with fn as_simple_notation(self) {
  self
}

///|
pub extend SimpleNotation with IsSimpleNotation::{as_simple_notation}

///|
pub impl IsNotation for SimpleNotation with fn as_notation(self) {
  Notation::from_jobject(self.0)
}

///|
pub extend SimpleNotation with IsNotation::{as_notation}

///|
pub impl @JavaLang.IsObject for SimpleNotation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleNotation with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleNotation::cast(
  obj : T,
) -> SimpleNotation? {
  @JniRuntime.cast(obj.as_jobject())
}
