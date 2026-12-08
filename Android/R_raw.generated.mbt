///|
/// Docs: <https://developer.android.com/reference/android/R.raw>
/// java: android.R$raw
pub struct R_raw(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_raw with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_raw with fn from_jobject(obj) {
  R_raw(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_raw with fn static_class_name() {
  Some(b"android/R$raw")
}

///|
pub impl Eq for R_raw with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_raw with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_raw with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_raw with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_raw with Eq::{equal, not_equal}

///|
pub extend R_raw with Hash::{hash_combine, hash}

///|
pub extend R_raw with Show::{output, to_string}

///|
pub impl @debug.Debug for R_raw with fn to_repr(self) {
  @debug.Repr::opaque_("R_raw", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_raw with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_raw {
  fn as_r_raw(Self) -> R_raw
}

///|
pub impl IsR_raw for R_raw with fn as_r_raw(self) {
  self
}

///|
pub extend R_raw with IsR_raw::{as_r_raw}

///|
pub impl @JavaLang.IsObject for R_raw with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_raw with @JavaLang.IsObject::{as_object}

///|
let m_r_raw__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$raw", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.raw#raw()>
pub fn R_raw::new() -> R_raw {
  let made = m_r_raw__new.invoke_new_0()
  match made {
    Some(obj) => R_raw::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_raw::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_raw::cast(obj : T) -> R_raw? {
  @JniRuntime.cast(obj.as_jobject())
}
