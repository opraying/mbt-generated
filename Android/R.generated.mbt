///|
/// Docs: <https://developer.android.com/reference/android/R>
/// java: android.R
pub struct R(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R with fn from_jobject(obj) {
  R(obj)
}

///|
pub impl @JniRuntime.JavaObject for R with fn static_class_name() {
  Some(b"android/R")
}

///|
pub impl Eq for R with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R with Eq::{equal, not_equal}

///|
pub extend R with Hash::{hash_combine, hash}

///|
pub extend R with Show::{output, to_string}

///|
pub impl @debug.Debug for R with fn to_repr(self) {
  @debug.Repr::opaque_("R", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R with @debug.Debug::{to_repr}

///|
pub(open) trait IsR {
  fn as_r(Self) -> R
}

///|
pub impl IsR for R with fn as_r(self) {
  self
}

///|
pub extend R with IsR::{as_r}

///|
pub impl @JavaLang.IsObject for R with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R with @JavaLang.IsObject::{as_object}

///|
let m_r__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R#R()>
pub fn R::new() -> R {
  let made = m_r__new.invoke_new_0()
  match made {
    Some(obj) => R::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R::cast(obj : T) -> R? {
  @JniRuntime.cast(obj.as_jobject())
}
