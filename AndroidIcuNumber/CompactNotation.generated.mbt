///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/CompactNotation>
/// java: android.icu.number.CompactNotation
pub struct CompactNotation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CompactNotation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CompactNotation with fn from_jobject(obj) {
  CompactNotation(obj)
}

///|
pub impl @JniRuntime.JavaObject for CompactNotation with fn static_class_name() {
  Some(b"android/icu/number/CompactNotation")
}

///|
pub impl Eq for CompactNotation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CompactNotation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CompactNotation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CompactNotation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CompactNotation with Eq::{equal, not_equal}

///|
pub extend CompactNotation with Hash::{hash_combine, hash}

///|
pub extend CompactNotation with Show::{output, to_string}

///|
pub impl @debug.Debug for CompactNotation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CompactNotation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CompactNotation with @debug.Debug::{to_repr}

///|
pub(open) trait IsCompactNotation {
  fn as_compact_notation(Self) -> CompactNotation
}

///|
pub impl IsCompactNotation for CompactNotation with fn as_compact_notation(self) {
  self
}

///|
pub extend CompactNotation with IsCompactNotation::{as_compact_notation}

///|
pub impl IsNotation for CompactNotation with fn as_notation(self) {
  Notation::from_jobject(self.0)
}

///|
pub extend CompactNotation with IsNotation::{as_notation}

///|
pub impl @JavaLang.IsObject for CompactNotation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CompactNotation with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] CompactNotation::cast(
  obj : T,
) -> CompactNotation? {
  @JniRuntime.cast(obj.as_jobject())
}
