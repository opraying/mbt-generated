///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator.AnimatorUpdateListener>
/// java: android.animation.ValueAnimator$AnimatorUpdateListener
pub struct ValueAnimator_AnimatorUpdateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ValueAnimator_AnimatorUpdateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ValueAnimator_AnimatorUpdateListener with fn from_jobject(
  obj,
) {
  ValueAnimator_AnimatorUpdateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ValueAnimator_AnimatorUpdateListener with fn static_class_name() {
  Some(b"android/animation/ValueAnimator$AnimatorUpdateListener")
}

///|
pub impl Eq for ValueAnimator_AnimatorUpdateListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ValueAnimator_AnimatorUpdateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ValueAnimator_AnimatorUpdateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ValueAnimator_AnimatorUpdateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ValueAnimator_AnimatorUpdateListener with Eq::{equal, not_equal}

///|
pub extend ValueAnimator_AnimatorUpdateListener with Hash::{hash_combine, hash}

///|
pub extend ValueAnimator_AnimatorUpdateListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ValueAnimator_AnimatorUpdateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ValueAnimator_AnimatorUpdateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ValueAnimator_AnimatorUpdateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsValueAnimator_AnimatorUpdateListener {
  fn as_value_animator_animator_update_listener(Self) -> ValueAnimator_AnimatorUpdateListener
}

///|
pub impl IsValueAnimator_AnimatorUpdateListener for ValueAnimator_AnimatorUpdateListener with fn as_value_animator_animator_update_listener(
  self,
) {
  self
}

///|
pub extend ValueAnimator_AnimatorUpdateListener with IsValueAnimator_AnimatorUpdateListener::{
  as_value_animator_animator_update_listener,
}

///|
pub impl @JavaLang.IsObject for ValueAnimator_AnimatorUpdateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ValueAnimator_AnimatorUpdateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_value_animator_animator_update_listener__on_animation_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/ValueAnimator$AnimatorUpdateListener", b"onAnimationUpdate",
  b"(Landroid/animation/ValueAnimator;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/ValueAnimator.AnimatorUpdateListener#onAnimationUpdate(android.animation.ValueAnimator)>
pub fn[T : IsValueAnimator] ValueAnimator_AnimatorUpdateListener::on_animation_update(
  self : ValueAnimator_AnimatorUpdateListener,
  animation : T,
) -> Unit {
  m_value_animator_animator_update_listener__on_animation_update.invoke_void_obj(
    self.0,
    animation.as_value_animator().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ValueAnimator_AnimatorUpdateListener::cast(
  obj : T,
) -> ValueAnimator_AnimatorUpdateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.animation.ValueAnimator$AnimatorUpdateListener.onAnimationUpdate`.
pub fn ValueAnimator_AnimatorUpdateListener::implement(
  on_animation_update : (ValueAnimator) -> Unit raise?,
) -> ValueAnimator_AnimatorUpdateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/animation/ValueAnimator$AnimatorUpdateListener"],
    (__sig, __args) => {
      if __sig == "onAnimationUpdate(Landroid/animation/ValueAnimator;)V" &&
        __args.length() >= 1 {
        let __a0 : ValueAnimator = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            ValueAnimator::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => ValueAnimator::from_jobject(obj)
        }
        on_animation_update(__a0)
        None
      } else {
        None
      }
    },
  )
  ValueAnimator_AnimatorUpdateListener::from_jobject(__proxy)
}
