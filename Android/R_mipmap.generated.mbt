///|
/// Docs: <https://developer.android.com/reference/android/R.mipmap>
/// java: android.R$mipmap
pub struct R_mipmap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_mipmap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_mipmap with fn from_jobject(obj) {
  R_mipmap(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_mipmap with fn static_class_name() {
  Some(b"android/R$mipmap")
}

///|
pub impl Eq for R_mipmap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_mipmap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_mipmap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_mipmap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_mipmap with Eq::{equal, not_equal}

///|
pub extend R_mipmap with Hash::{hash_combine, hash}

///|
pub extend R_mipmap with Show::{output, to_string}

///|
pub impl @debug.Debug for R_mipmap with fn to_repr(self) {
  @debug.Repr::opaque_("R_mipmap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_mipmap with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_mipmap {
  fn as_r_mipmap(Self) -> R_mipmap
}

///|
pub impl IsR_mipmap for R_mipmap with fn as_r_mipmap(self) {
  self
}

///|
pub extend R_mipmap with IsR_mipmap::{as_r_mipmap}

///|
pub impl @JavaLang.IsObject for R_mipmap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_mipmap with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.mipmap#sym_def_app_icon>
pub const R_mipmap_sym_def_app_icon : Int32 = 17629184

///|
let m_r_mipmap__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$mipmap", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.mipmap#mipmap()>
pub fn R_mipmap::new() -> R_mipmap {
  let made = m_r_mipmap__new.invoke_new_0()
  match made {
    Some(obj) => R_mipmap::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_mipmap::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_mipmap::cast(obj : T) -> R_mipmap? {
  @JniRuntime.cast(obj.as_jobject())
}
