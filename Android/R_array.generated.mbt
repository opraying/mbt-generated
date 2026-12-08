///|
/// Docs: <https://developer.android.com/reference/android/R.array>
/// java: android.R$array
pub struct R_array(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_array with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_array with fn from_jobject(obj) {
  R_array(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_array with fn static_class_name() {
  Some(b"android/R$array")
}

///|
pub impl Eq for R_array with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_array with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_array with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_array with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_array with Eq::{equal, not_equal}

///|
pub extend R_array with Hash::{hash_combine, hash}

///|
pub extend R_array with Show::{output, to_string}

///|
pub impl @debug.Debug for R_array with fn to_repr(self) {
  @debug.Repr::opaque_("R_array", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_array with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_array {
  fn as_r_array(Self) -> R_array
}

///|
pub impl IsR_array for R_array with fn as_r_array(self) {
  self
}

///|
pub extend R_array with IsR_array::{as_r_array}

///|
pub impl @JavaLang.IsObject for R_array with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_array with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.array#emailAddressTypes>
pub const R_array_emailAddressTypes : Int32 = 17235968

///|
/// Docs: <https://developer.android.com/reference/android/R.array#imProtocols>
pub const R_array_imProtocols : Int32 = 17235969

///|
/// Docs: <https://developer.android.com/reference/android/R.array#organizationTypes>
pub const R_array_organizationTypes : Int32 = 17235970

///|
/// Docs: <https://developer.android.com/reference/android/R.array#phoneTypes>
pub const R_array_phoneTypes : Int32 = 17235971

///|
/// Docs: <https://developer.android.com/reference/android/R.array#postalAddressTypes>
pub const R_array_postalAddressTypes : Int32 = 17235972

///|
let m_r_array__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$array", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.array#array()>
pub fn R_array::new() -> R_array {
  let made = m_r_array__new.invoke_new_0()
  match made {
    Some(obj) => R_array::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_array::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_array::cast(obj : T) -> R_array? {
  @JniRuntime.cast(obj.as_jobject())
}
