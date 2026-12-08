///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter>
/// java: android.animation.AnimatorListenerAdapter
pub struct AnimatorListenerAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimatorListenerAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimatorListenerAdapter with fn from_jobject(
  obj,
) {
  AnimatorListenerAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimatorListenerAdapter with fn static_class_name() {
  Some(b"android/animation/AnimatorListenerAdapter")
}

///|
pub impl Eq for AnimatorListenerAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimatorListenerAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimatorListenerAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimatorListenerAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimatorListenerAdapter with Eq::{equal, not_equal}

///|
pub extend AnimatorListenerAdapter with Hash::{hash_combine, hash}

///|
pub extend AnimatorListenerAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimatorListenerAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnimatorListenerAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimatorListenerAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimatorListenerAdapter {
  fn as_animator_listener_adapter(Self) -> AnimatorListenerAdapter
}

///|
pub impl IsAnimatorListenerAdapter for AnimatorListenerAdapter with fn as_animator_listener_adapter(
  self,
) {
  self
}

///|
pub extend AnimatorListenerAdapter with IsAnimatorListenerAdapter::{
  as_animator_listener_adapter,
}

///|
pub impl IsAnimator_AnimatorListener for AnimatorListenerAdapter with fn as_animator_animator_listener(
  self,
) {
  Animator_AnimatorListener::from_jobject(self.0)
}

///|
pub extend AnimatorListenerAdapter with IsAnimator_AnimatorListener::{
  as_animator_animator_listener,
}

///|
pub impl IsAnimator_AnimatorPauseListener for AnimatorListenerAdapter with fn as_animator_animator_pause_listener(
  self,
) {
  Animator_AnimatorPauseListener::from_jobject(self.0)
}

///|
pub extend AnimatorListenerAdapter with IsAnimator_AnimatorPauseListener::{
  as_animator_animator_pause_listener,
}

///|
pub impl @JavaLang.IsObject for AnimatorListenerAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimatorListenerAdapter with @JavaLang.IsObject::{as_object}

///|
let m_animator_listener_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorListenerAdapter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter#AnimatorListenerAdapter()>
pub fn AnimatorListenerAdapter::new() -> AnimatorListenerAdapter {
  let made = m_animator_listener_adapter__new.invoke_new_0()
  match made {
    Some(obj) => AnimatorListenerAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimatorListenerAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animator_listener_adapter__on_animation_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorListenerAdapter", b"onAnimationCancel", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter#onAnimationCancel(android.animation.Animator)>
pub fn[T : IsAnimator] AnimatorListenerAdapter::on_animation_cancel(
  self : AnimatorListenerAdapter,
  animation : T,
) -> Unit {
  m_animator_listener_adapter__on_animation_cancel.invoke_void_obj(
    self.0,
    animation.as_animator().as_jobject(),
  )
}

///|
let m_animator_listener_adapter__on_animation_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorListenerAdapter", b"onAnimationEnd", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter#onAnimationEnd(android.animation.Animator)>
pub fn[T : IsAnimator] AnimatorListenerAdapter::on_animation_end(
  self : AnimatorListenerAdapter,
  animation : T,
) -> Unit {
  m_animator_listener_adapter__on_animation_end.invoke_void_obj(
    self.0,
    animation.as_animator().as_jobject(),
  )
}

///|
let m_animator_listener_adapter__on_animation_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorListenerAdapter", b"onAnimationPause", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter#onAnimationPause(android.animation.Animator)>
pub fn[T : IsAnimator] AnimatorListenerAdapter::on_animation_pause(
  self : AnimatorListenerAdapter,
  animation : T,
) -> Unit {
  m_animator_listener_adapter__on_animation_pause.invoke_void_obj(
    self.0,
    animation.as_animator().as_jobject(),
  )
}

///|
let m_animator_listener_adapter__on_animation_repeat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorListenerAdapter", b"onAnimationRepeat", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter#onAnimationRepeat(android.animation.Animator)>
pub fn[T : IsAnimator] AnimatorListenerAdapter::on_animation_repeat(
  self : AnimatorListenerAdapter,
  animation : T,
) -> Unit {
  m_animator_listener_adapter__on_animation_repeat.invoke_void_obj(
    self.0,
    animation.as_animator().as_jobject(),
  )
}

///|
let m_animator_listener_adapter__on_animation_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorListenerAdapter", b"onAnimationResume", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter#onAnimationResume(android.animation.Animator)>
pub fn[T : IsAnimator] AnimatorListenerAdapter::on_animation_resume(
  self : AnimatorListenerAdapter,
  animation : T,
) -> Unit {
  m_animator_listener_adapter__on_animation_resume.invoke_void_obj(
    self.0,
    animation.as_animator().as_jobject(),
  )
}

///|
let m_animator_listener_adapter__on_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorListenerAdapter", b"onAnimationStart", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorListenerAdapter#onAnimationStart(android.animation.Animator)>
pub fn[T : IsAnimator] AnimatorListenerAdapter::on_animation_start(
  self : AnimatorListenerAdapter,
  animation : T,
) -> Unit {
  m_animator_listener_adapter__on_animation_start.invoke_void_obj(
    self.0,
    animation.as_animator().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimatorListenerAdapter::cast(
  obj : T,
) -> AnimatorListenerAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationStart(android.animation.Animator,%20boolean)>
pub fn[T : IsAnimator] AnimatorListenerAdapter::on_animation_start_bool(
  self : AnimatorListenerAdapter,
  animation : T,
  is_reverse : Bool,
) -> Unit {
  self
  .as_animator_animator_listener()
  .on_animation_start_bool(animation, is_reverse)
}

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationEnd(android.animation.Animator,%20boolean)>
pub fn[T : IsAnimator] AnimatorListenerAdapter::on_animation_end_bool(
  self : AnimatorListenerAdapter,
  animation : T,
  is_reverse : Bool,
) -> Unit {
  self
  .as_animator_animator_listener()
  .on_animation_end_bool(animation, is_reverse)
}
