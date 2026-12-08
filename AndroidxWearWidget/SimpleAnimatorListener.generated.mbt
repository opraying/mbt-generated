///|
/// Convenience class for listening for Animator events that implements the AnimatorListener interface and allows extending only methods that are necessary.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SimpleAnimatorListener>
/// java: androidx.wear.widget.SimpleAnimatorListener
pub struct SimpleAnimatorListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleAnimatorListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleAnimatorListener with fn from_jobject(
  obj,
) {
  SimpleAnimatorListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleAnimatorListener with fn static_class_name() {
  Some(b"androidx/wear/widget/SimpleAnimatorListener")
}

///|
pub impl Eq for SimpleAnimatorListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleAnimatorListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleAnimatorListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleAnimatorListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleAnimatorListener with Eq::{equal, not_equal}

///|
pub extend SimpleAnimatorListener with Hash::{hash_combine, hash}

///|
pub extend SimpleAnimatorListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleAnimatorListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleAnimatorListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleAnimatorListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleAnimatorListener {
  fn as_simple_animator_listener(Self) -> SimpleAnimatorListener
}

///|
pub impl IsSimpleAnimatorListener for SimpleAnimatorListener with fn as_simple_animator_listener(
  self,
) {
  self
}

///|
pub extend SimpleAnimatorListener with IsSimpleAnimatorListener::{
  as_simple_animator_listener,
}

///|
pub impl @AndroidAnimation.IsAnimator_AnimatorListener for SimpleAnimatorListener with fn as_animator_animator_listener(
  self,
) {
  @AndroidAnimation.Animator_AnimatorListener::from_jobject(self.0)
}

///|
pub extend SimpleAnimatorListener with @AndroidAnimation.IsAnimator_AnimatorListener::{
  as_animator_animator_listener,
}

///|
pub impl @JavaLang.IsObject for SimpleAnimatorListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleAnimatorListener with @JavaLang.IsObject::{as_object}

///|
let m_simple_animator_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SimpleAnimatorListener", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SimpleAnimatorListener#SimpleAnimatorListener()>
pub fn SimpleAnimatorListener::new() -> SimpleAnimatorListener {
  let made = m_simple_animator_listener__new.invoke_new_0()
  match made {
    Some(obj) => SimpleAnimatorListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleAnimatorListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_animator_listener__on_animation_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SimpleAnimatorListener", b"onAnimationCancel", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SimpleAnimatorListener#onAnimationCancel(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] SimpleAnimatorListener::on_animation_cancel(
  self : SimpleAnimatorListener,
  animator : T,
) -> Unit {
  m_simple_animator_listener__on_animation_cancel.invoke_void_obj(
    self.0,
    animator.as_animator().as_jobject(),
  )
}

///|
let m_simple_animator_listener__on_animation_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SimpleAnimatorListener", b"onAnimationComplete", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Called when the animation finishes.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SimpleAnimatorListener#onAnimationComplete(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] SimpleAnimatorListener::on_animation_complete(
  self : SimpleAnimatorListener,
  animator : T,
) -> Unit {
  m_simple_animator_listener__on_animation_complete.invoke_void_obj(
    self.0,
    animator.as_animator().as_jobject(),
  )
}

///|
let m_simple_animator_listener__on_animation_end_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SimpleAnimatorListener", b"onAnimationEnd", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SimpleAnimatorListener#onAnimationEnd(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] SimpleAnimatorListener::on_animation_end_ret_void(
  self : SimpleAnimatorListener,
  animator : T,
) -> Unit {
  m_simple_animator_listener__on_animation_end_ret_void.invoke_void_obj(
    self.0,
    animator.as_animator().as_jobject(),
  )
}

///|
let m_simple_animator_listener__on_animation_repeat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SimpleAnimatorListener", b"onAnimationRepeat", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SimpleAnimatorListener#onAnimationRepeat(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] SimpleAnimatorListener::on_animation_repeat(
  self : SimpleAnimatorListener,
  animator : T,
) -> Unit {
  m_simple_animator_listener__on_animation_repeat.invoke_void_obj(
    self.0,
    animator.as_animator().as_jobject(),
  )
}

///|
let m_simple_animator_listener__on_animation_start_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SimpleAnimatorListener", b"onAnimationStart", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SimpleAnimatorListener#onAnimationStart(android.animation.Animator)>
pub fn[T : @AndroidAnimation.IsAnimator] SimpleAnimatorListener::on_animation_start_ret_void(
  self : SimpleAnimatorListener,
  animator : T,
) -> Unit {
  m_simple_animator_listener__on_animation_start_ret_void.invoke_void_obj(
    self.0,
    animator.as_animator().as_jobject(),
  )
}

///|
let m_simple_animator_listener__was_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SimpleAnimatorListener", b"wasCanceled", b"()Z", false,
)

///|
/// Provides information if the animation was cancelled.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SimpleAnimatorListener#wasCanceled()>
pub fn SimpleAnimatorListener::was_canceled(
  self : SimpleAnimatorListener,
) -> Bool {
  let value = m_simple_animator_listener__was_canceled.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleAnimatorListener::cast(
  obj : T,
) -> SimpleAnimatorListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationStart(android.animation.Animator,%20boolean)>
pub fn[T : @AndroidAnimation.IsAnimator] SimpleAnimatorListener::on_animation_start_bool(
  self : SimpleAnimatorListener,
  animation : T,
  is_reverse : Bool,
) -> Unit {
  self
  .as_animator_animator_listener()
  .on_animation_start_bool(animation, is_reverse)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationEnd(android.animation.Animator,%20boolean)>
pub fn[T : @AndroidAnimation.IsAnimator] SimpleAnimatorListener::on_animation_end_bool(
  self : SimpleAnimatorListener,
  animation : T,
  is_reverse : Bool,
) -> Unit {
  self
  .as_animator_animator_listener()
  .on_animation_end_bool(animation, is_reverse)
}
