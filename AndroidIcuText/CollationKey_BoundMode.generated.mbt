///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey.BoundMode>
/// java: android.icu.text.CollationKey$BoundMode
pub struct CollationKey_BoundMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CollationKey_BoundMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CollationKey_BoundMode with fn from_jobject(
  obj,
) {
  CollationKey_BoundMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for CollationKey_BoundMode with fn static_class_name() {
  Some(b"android/icu/text/CollationKey$BoundMode")
}

///|
pub impl Eq for CollationKey_BoundMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CollationKey_BoundMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CollationKey_BoundMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CollationKey_BoundMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CollationKey_BoundMode with Eq::{equal, not_equal}

///|
pub extend CollationKey_BoundMode with Hash::{hash_combine, hash}

///|
pub extend CollationKey_BoundMode with Show::{output, to_string}

///|
pub impl @debug.Debug for CollationKey_BoundMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CollationKey_BoundMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CollationKey_BoundMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsCollationKey_BoundMode {
  fn as_collation_key_bound_mode(Self) -> CollationKey_BoundMode
}

///|
pub impl IsCollationKey_BoundMode for CollationKey_BoundMode with fn as_collation_key_bound_mode(
  self,
) {
  self
}

///|
pub extend CollationKey_BoundMode with IsCollationKey_BoundMode::{
  as_collation_key_bound_mode,
}

///|
pub impl @JavaLang.IsObject for CollationKey_BoundMode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CollationKey_BoundMode with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey.BoundMode#LOWER>
pub const CollationKey_BoundMode_LOWER : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey.BoundMode#UPPER>
pub const CollationKey_BoundMode_UPPER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CollationKey.BoundMode#UPPER_LONG>
pub const CollationKey_BoundMode_UPPER_LONG : Int32 = 2

///|
pub fn[T : @JniRuntime.JavaObject] CollationKey_BoundMode::cast(
  obj : T,
) -> CollationKey_BoundMode? {
  @JniRuntime.cast(obj.as_jobject())
}
