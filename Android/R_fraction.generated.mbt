/// Docs: <https://developer.android.com/reference/android/R.fraction>
/// java: android.R$fraction
pub struct R_fraction(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for R_fraction with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for R_fraction with from_jobject(obj) {
  R_fraction(obj)
}

pub impl @JniRuntime.JavaObject for R_fraction with static_class_name() {
  Some(b"android/R$fraction")
}

pub impl Eq for R_fraction with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for R_fraction with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for R_fraction with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend R_fraction with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend R_fraction with Eq::{equal, not_equal}

pub extend R_fraction with Hash::{hash_combine, hash}

pub extend R_fraction with Show::{output, to_string}

pub impl @debug.Debug for R_fraction with to_repr(self) {
  @debug.Repr::opaque_("R_fraction", @debug.Repr::literal(self.0.to_string()))
}

pub extend R_fraction with @debug.Debug::{to_repr}

pub(open) trait IsR_fraction {
  as_r_fraction(Self) -> R_fraction
}

pub impl IsR_fraction for R_fraction with as_r_fraction(self) {
  self
}

pub extend R_fraction with IsR_fraction::{as_r_fraction}

pub impl @JavaLang.IsObject for R_fraction with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend R_fraction with @JavaLang.IsObject::{as_object}

let m_r_fraction__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/R$fraction", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/R.fraction#fraction()>
pub fn R_fraction::new() -> R_fraction {
  let made = m_r_fraction__new.invoke_new_0()
  match made {
    Some(obj) => R_fraction::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_fraction::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] R_fraction::cast(obj : T) -> R_fraction? {
  @JniRuntime.cast(obj.as_jobject())
}

