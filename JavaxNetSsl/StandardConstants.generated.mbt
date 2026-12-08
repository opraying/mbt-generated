///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/StandardConstants>
/// java: javax.net.ssl.StandardConstants
pub struct StandardConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StandardConstants with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StandardConstants with fn from_jobject(obj) {
  StandardConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for StandardConstants with fn static_class_name() {
  Some(b"javax/net/ssl/StandardConstants")
}

///|
pub impl Eq for StandardConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StandardConstants with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StandardConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StandardConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StandardConstants with Eq::{equal, not_equal}

///|
pub extend StandardConstants with Hash::{hash_combine, hash}

///|
pub extend StandardConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for StandardConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StandardConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StandardConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsStandardConstants {
  fn as_standard_constants(Self) -> StandardConstants
}

///|
pub impl IsStandardConstants for StandardConstants with fn as_standard_constants(
  self,
) {
  self
}

///|
pub extend StandardConstants with IsStandardConstants::{as_standard_constants}

///|
pub impl @JavaLang.IsObject for StandardConstants with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StandardConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/StandardConstants#SNI_HOST_NAME>
pub const StandardConstants_SNI_HOST_NAME : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] StandardConstants::cast(
  obj : T,
) -> StandardConstants? {
  @JniRuntime.cast(obj.as_jobject())
}
