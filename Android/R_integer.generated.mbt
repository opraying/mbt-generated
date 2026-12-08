///|
/// Docs: <https://developer.android.com/reference/android/R.integer>
/// java: android.R$integer
pub struct R_integer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_integer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_integer with fn from_jobject(obj) {
  R_integer(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_integer with fn static_class_name() {
  Some(b"android/R$integer")
}

///|
pub impl Eq for R_integer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_integer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_integer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_integer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_integer with Eq::{equal, not_equal}

///|
pub extend R_integer with Hash::{hash_combine, hash}

///|
pub extend R_integer with Show::{output, to_string}

///|
pub impl @debug.Debug for R_integer with fn to_repr(self) {
  @debug.Repr::opaque_("R_integer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_integer with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_integer {
  fn as_r_integer(Self) -> R_integer
}

///|
pub impl IsR_integer for R_integer with fn as_r_integer(self) {
  self
}

///|
pub extend R_integer with IsR_integer::{as_r_integer}

///|
pub impl @JavaLang.IsObject for R_integer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_integer with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.integer#config_longAnimTime>
pub const R_integer_config_longAnimTime : Int32 = 17694722

///|
/// Docs: <https://developer.android.com/reference/android/R.integer#config_mediumAnimTime>
pub const R_integer_config_mediumAnimTime : Int32 = 17694721

///|
/// Docs: <https://developer.android.com/reference/android/R.integer#config_shortAnimTime>
pub const R_integer_config_shortAnimTime : Int32 = 17694720

///|
/// Docs: <https://developer.android.com/reference/android/R.integer#status_bar_notification_info_maxnum>
pub const R_integer_status_bar_notification_info_maxnum : Int32 = 17694723

///|
let m_r_integer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$integer", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.integer#integer()>
pub fn R_integer::new() -> R_integer {
  let made = m_r_integer__new.invoke_new_0()
  match made {
    Some(obj) => R_integer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_integer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_integer::cast(obj : T) -> R_integer? {
  @JniRuntime.cast(obj.as_jobject())
}
