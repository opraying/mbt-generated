///|
/// java: android.icu.util.ULocale
/// shell: name only
pub struct ULocale(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ULocale with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ULocale with fn from_jobject(obj) {
  ULocale(obj)
}

///|
pub impl @JniRuntime.JavaObject for ULocale with fn static_class_name() {
  Some(b"android/icu/util/ULocale")
}

///|
pub impl Eq for ULocale with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ULocale with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ULocale with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ULocale with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ULocale with Eq::{equal, not_equal}

///|
pub extend ULocale with Hash::{hash_combine, hash}

///|
pub extend ULocale with Show::{output, to_string}

///|
pub impl @debug.Debug for ULocale with fn to_repr(self) {
  @debug.Repr::opaque_("ULocale", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ULocale with @debug.Debug::{to_repr}

///|
pub(open) trait IsULocale {
  fn as_u_locale(Self) -> ULocale
}

///|
pub impl IsULocale for ULocale with fn as_u_locale(self) {
  self
}

///|
pub extend ULocale with IsULocale::{as_u_locale}
