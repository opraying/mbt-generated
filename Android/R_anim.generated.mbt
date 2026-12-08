///|
/// Docs: <https://developer.android.com/reference/android/R.anim>
/// java: android.R$anim
pub struct R_anim(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_anim with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_anim with fn from_jobject(obj) {
  R_anim(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_anim with fn static_class_name() {
  Some(b"android/R$anim")
}

///|
pub impl Eq for R_anim with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_anim with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_anim with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_anim with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_anim with Eq::{equal, not_equal}

///|
pub extend R_anim with Hash::{hash_combine, hash}

///|
pub extend R_anim with Show::{output, to_string}

///|
pub impl @debug.Debug for R_anim with fn to_repr(self) {
  @debug.Repr::opaque_("R_anim", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend R_anim with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_anim {
  fn as_r_anim(Self) -> R_anim
}

///|
pub impl IsR_anim for R_anim with fn as_r_anim(self) {
  self
}

///|
pub extend R_anim with IsR_anim::{as_r_anim}

///|
pub impl @JavaLang.IsObject for R_anim with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_anim with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#accelerate_decelerate_interpolator>
pub const R_anim_accelerate_decelerate_interpolator : Int32 = 17432580

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#accelerate_interpolator>
pub const R_anim_accelerate_interpolator : Int32 = 17432581

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#anticipate_interpolator>
pub const R_anim_anticipate_interpolator : Int32 = 17432583

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#anticipate_overshoot_interpolator>
pub const R_anim_anticipate_overshoot_interpolator : Int32 = 17432585

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#bounce_interpolator>
pub const R_anim_bounce_interpolator : Int32 = 17432586

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#cycle_interpolator>
pub const R_anim_cycle_interpolator : Int32 = 17432588

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#decelerate_interpolator>
pub const R_anim_decelerate_interpolator : Int32 = 17432582

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#fade_in>
pub const R_anim_fade_in : Int32 = 17432576

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#fade_out>
pub const R_anim_fade_out : Int32 = 17432577

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#linear_interpolator>
pub const R_anim_linear_interpolator : Int32 = 17432587

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#overshoot_interpolator>
pub const R_anim_overshoot_interpolator : Int32 = 17432584

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#slide_in_left>
pub const R_anim_slide_in_left : Int32 = 17432578

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#slide_out_right>
pub const R_anim_slide_out_right : Int32 = 17432579

///|
let m_r_anim__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$anim", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.anim#anim()>
pub fn R_anim::new() -> R_anim {
  let made = m_r_anim__new.invoke_new_0()
  match made {
    Some(obj) => R_anim::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_anim::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_anim::cast(obj : T) -> R_anim? {
  @JniRuntime.cast(obj.as_jobject())
}
