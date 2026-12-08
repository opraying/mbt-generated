///|
/// Docs: <https://developer.android.com/reference/android/R.plurals>
/// java: android.R$plurals
pub struct R_plurals(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_plurals with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_plurals with fn from_jobject(obj) {
  R_plurals(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_plurals with fn static_class_name() {
  Some(b"android/R$plurals")
}

///|
pub impl Eq for R_plurals with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_plurals with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_plurals with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_plurals with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_plurals with Eq::{equal, not_equal}

///|
pub extend R_plurals with Hash::{hash_combine, hash}

///|
pub extend R_plurals with Show::{output, to_string}

///|
pub impl @debug.Debug for R_plurals with fn to_repr(self) {
  @debug.Repr::opaque_("R_plurals", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_plurals with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_plurals {
  fn as_r_plurals(Self) -> R_plurals
}

///|
pub impl IsR_plurals for R_plurals with fn as_r_plurals(self) {
  self
}

///|
pub extend R_plurals with IsR_plurals::{as_r_plurals}

///|
pub impl @JavaLang.IsObject for R_plurals with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_plurals with @JavaLang.IsObject::{as_object}

///|
let m_r_plurals__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$plurals", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.plurals#plurals()>
pub fn R_plurals::new() -> R_plurals {
  let made = m_r_plurals__new.invoke_new_0()
  match made {
    Some(obj) => R_plurals::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_plurals::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_plurals::cast(obj : T) -> R_plurals? {
  @JniRuntime.cast(obj.as_jobject())
}
