///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator>
/// java: android.R$interpolator
pub struct R_interpolator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for R_interpolator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for R_interpolator with fn from_jobject(obj) {
  R_interpolator(obj)
}

///|
pub impl @JniRuntime.JavaObject for R_interpolator with fn static_class_name() {
  Some(b"android/R$interpolator")
}

///|
pub impl Eq for R_interpolator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for R_interpolator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for R_interpolator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend R_interpolator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend R_interpolator with Eq::{equal, not_equal}

///|
pub extend R_interpolator with Hash::{hash_combine, hash}

///|
pub extend R_interpolator with Show::{output, to_string}

///|
pub impl @debug.Debug for R_interpolator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "R_interpolator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend R_interpolator with @debug.Debug::{to_repr}

///|
pub(open) trait IsR_interpolator {
  fn as_r_interpolator(Self) -> R_interpolator
}

///|
pub impl IsR_interpolator for R_interpolator with fn as_r_interpolator(self) {
  self
}

///|
pub extend R_interpolator with IsR_interpolator::{as_r_interpolator}

///|
pub impl @JavaLang.IsObject for R_interpolator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend R_interpolator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#accelerate_cubic>
pub const R_interpolator_accelerate_cubic : Int32 = 17563650

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#accelerate_decelerate>
pub const R_interpolator_accelerate_decelerate : Int32 = 17563654

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#accelerate_quad>
pub const R_interpolator_accelerate_quad : Int32 = 17563648

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#accelerate_quint>
pub const R_interpolator_accelerate_quint : Int32 = 17563652

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#anticipate>
pub const R_interpolator_anticipate : Int32 = 17563655

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#anticipate_overshoot>
pub const R_interpolator_anticipate_overshoot : Int32 = 17563657

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#bounce>
pub const R_interpolator_bounce : Int32 = 17563658

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#cycle>
pub const R_interpolator_cycle : Int32 = 17563660

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#decelerate_cubic>
pub const R_interpolator_decelerate_cubic : Int32 = 17563651

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#decelerate_quad>
pub const R_interpolator_decelerate_quad : Int32 = 17563649

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#decelerate_quint>
pub const R_interpolator_decelerate_quint : Int32 = 17563653

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#fast_out_extra_slow_in>
pub const R_interpolator_fast_out_extra_slow_in : Int32 = 17563674

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#fast_out_linear_in>
pub const R_interpolator_fast_out_linear_in : Int32 = 17563663

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#fast_out_slow_in>
pub const R_interpolator_fast_out_slow_in : Int32 = 17563661

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#linear>
pub const R_interpolator_linear : Int32 = 17563659

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#linear_out_slow_in>
pub const R_interpolator_linear_out_slow_in : Int32 = 17563662

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#overshoot>
pub const R_interpolator_overshoot : Int32 = 17563656

///|
let m_r_interpolator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/R$interpolator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/R.interpolator#interpolator()>
pub fn R_interpolator::new() -> R_interpolator {
  let made = m_r_interpolator__new.invoke_new_0()
  match made {
    Some(obj) => R_interpolator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_interpolator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] R_interpolator::cast(
  obj : T,
) -> R_interpolator? {
  @JniRuntime.cast(obj.as_jobject())
}
