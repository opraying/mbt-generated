///|
/// Docs: <https://developer.android.com/reference/android/R.animator>
/// java: android.R$animator
pub struct R_animator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_animator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_animator with fn from_jobject(obj) {
  R_animator(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_animator with fn static_class_name() {
  Some(b"android/R$animator")
}

///|
pub impl Eq for R_animator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_animator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_animator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_animator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_animator with Eq::{equal, not_equal}

///|
pub extend R_animator with Hash::{hash_combine, hash}

///|
pub extend R_animator with Show::{output, to_string}

///|
pub impl @debug.Debug for R_animator with fn to_repr(self) {
  @debug.Repr::opaque_("R_animator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_animator with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_animator {
  fn as_r_animator(Self) -> R_animator
}

///|
pub impl IsR_animator for R_animator with fn as_r_animator(self) {
  self
}

///|
pub extend R_animator with IsR_animator::{as_r_animator}

///|
pub impl @JavaLang.IsObject for R_animator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_animator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.animator#fade_in>
pub const R_animator_fade_in : Int32 = 17498112

///|
/// Docs: <https://developer.android.com/reference/android/R.animator#fade_out>
pub const R_animator_fade_out : Int32 = 17498113

///|
let m_r_animator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$animator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.animator#animator()>
pub fn R_animator::new() -> R_animator {
  let made = m_r_animator__new.invoke_new_0()
  match made {
    Some(obj) => R_animator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_animator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_animator::cast(obj : T) -> R_animator? {
  @JniRuntime.cast(obj.as_jobject())
}
