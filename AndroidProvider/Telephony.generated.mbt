///|
/// The Telephony provider contains data related to phone operation, specifically SMS and MMS messages, access to the APN list, including the MMSC to use, and the service state.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony>
/// java: android.provider.Telephony
pub struct Telephony(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony with fn from_jobject(obj) {
  Telephony(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony with fn static_class_name() {
  Some(b"android/provider/Telephony")
}

///|
pub impl Eq for Telephony with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony with Eq::{equal, not_equal}

///|
pub extend Telephony with Hash::{hash_combine, hash}

///|
pub extend Telephony with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony with fn to_repr(self) {
  @debug.Repr::opaque_("Telephony", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Telephony with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony {
  fn as_telephony(Self) -> Telephony
}

///|
pub impl IsTelephony for Telephony with fn as_telephony(self) {
  self
}

///|
pub extend Telephony with IsTelephony::{as_telephony}

///|
pub impl @JavaLang.IsObject for Telephony with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Telephony::cast(obj : T) -> Telephony? {
  @JniRuntime.cast(obj.as_jobject())
}
