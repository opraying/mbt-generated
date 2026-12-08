///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator.DurationScaleChangeListener>
/// java: android.animation.ValueAnimator$DurationScaleChangeListener
pub struct ValueAnimator_DurationScaleChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ValueAnimator_DurationScaleChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ValueAnimator_DurationScaleChangeListener with fn from_jobject(
  obj,
) {
  ValueAnimator_DurationScaleChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ValueAnimator_DurationScaleChangeListener with fn static_class_name() {
  Some(b"android/animation/ValueAnimator$DurationScaleChangeListener")
}

///|
pub impl Eq for ValueAnimator_DurationScaleChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ValueAnimator_DurationScaleChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ValueAnimator_DurationScaleChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ValueAnimator_DurationScaleChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ValueAnimator_DurationScaleChangeListener with Eq::{equal, not_equal}

///|
pub extend ValueAnimator_DurationScaleChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ValueAnimator_DurationScaleChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ValueAnimator_DurationScaleChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ValueAnimator_DurationScaleChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ValueAnimator_DurationScaleChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsValueAnimator_DurationScaleChangeListener {
  fn as_value_animator_duration_scale_change_listener(Self) -> ValueAnimator_DurationScaleChangeListener
}

///|
pub impl IsValueAnimator_DurationScaleChangeListener for ValueAnimator_DurationScaleChangeListener with fn as_value_animator_duration_scale_change_listener(
  self,
) {
  self
}

///|
pub extend ValueAnimator_DurationScaleChangeListener with IsValueAnimator_DurationScaleChangeListener::{
  as_value_animator_duration_scale_change_listener,
}

///|
pub impl @JavaLang.IsObject for ValueAnimator_DurationScaleChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ValueAnimator_DurationScaleChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_value_animator_duration_scale_change_listener__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator$DurationScaleChangeListener", b"onChanged", b"(F)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator.DurationScaleChangeListener#onChanged(float)>
pub fn ValueAnimator_DurationScaleChangeListener::on_changed(
  self : ValueAnimator_DurationScaleChangeListener,
  arg0 : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_value_animator_duration_scale_change_listener__on_changed.invoke_void_f32(
    self.0,
    arg0,
  )
}

///|
pub fn ValueAnimator_DurationScaleChangeListener::on_changed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] ValueAnimator_DurationScaleChangeListener::cast(
  obj : T,
) -> ValueAnimator_DurationScaleChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.animation.ValueAnimator$DurationScaleChangeListener.onChanged`.
pub fn ValueAnimator_DurationScaleChangeListener::implement(
  on_changed : (Float) -> Unit raise?,
) -> ValueAnimator_DurationScaleChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/animation/ValueAnimator$DurationScaleChangeListener"],
    (__sig, __args) => {
      if __sig == "onChanged(F)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_float(__args[0])
        on_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  ValueAnimator_DurationScaleChangeListener::from_jobject(__proxy)
}
