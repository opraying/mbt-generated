///|
/// Docs: <https://developer.android.com/reference/android/R.bool>
/// java: android.R$bool
pub struct R_bool(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_bool with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_bool with fn from_jobject(obj) {
  R_bool(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_bool with fn static_class_name() {
  Some(b"android/R$bool")
}

///|
pub impl Eq for R_bool with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_bool with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_bool with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_bool with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_bool with Eq::{equal, not_equal}

///|
pub extend R_bool with Hash::{hash_combine, hash}

///|
pub extend R_bool with Show::{output, to_string}

///|
pub impl @debug.Debug for R_bool with fn to_repr(self) {
  @debug.Repr::opaque_("R_bool", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_bool with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_bool {
  fn as_r_bool(Self) -> R_bool
}

///|
pub impl IsR_bool for R_bool with fn as_r_bool(self) {
  self
}

///|
pub extend R_bool with IsR_bool::{as_r_bool}

///|
pub impl @JavaLang.IsObject for R_bool with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_bool with @JavaLang.IsObject::{as_object}

///|
let m_r_bool__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$bool", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.bool#bool()>
pub fn R_bool::new() -> R_bool {
  let made = m_r_bool__new.invoke_new_0()
  match made {
    Some(obj) => R_bool::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_bool::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_bool::cast(obj : T) -> R_bool? {
  @JniRuntime.cast(obj.as_jobject())
}
