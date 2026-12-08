///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorPauseListener>
/// java: android.animation.Animator$AnimatorPauseListener
pub struct Animator_AnimatorPauseListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Animator_AnimatorPauseListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Animator_AnimatorPauseListener with fn from_jobject(
  obj,
) {
  Animator_AnimatorPauseListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Animator_AnimatorPauseListener with fn static_class_name() {
  Some(b"android/animation/Animator$AnimatorPauseListener")
}

///|
pub impl Eq for Animator_AnimatorPauseListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Animator_AnimatorPauseListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Animator_AnimatorPauseListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Animator_AnimatorPauseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Animator_AnimatorPauseListener with Eq::{equal, not_equal}

///|
pub extend Animator_AnimatorPauseListener with Hash::{hash_combine, hash}

///|
pub extend Animator_AnimatorPauseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for Animator_AnimatorPauseListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Animator_AnimatorPauseListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Animator_AnimatorPauseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimator_AnimatorPauseListener {
  fn as_animator_animator_pause_listener(Self) -> Animator_AnimatorPauseListener
}

///|
pub impl IsAnimator_AnimatorPauseListener for Animator_AnimatorPauseListener with fn as_animator_animator_pause_listener(
  self,
) {
  self
}

///|
pub extend Animator_AnimatorPauseListener with IsAnimator_AnimatorPauseListener::{
  as_animator_animator_pause_listener,
}

///|
pub impl @JavaLang.IsObject for Animator_AnimatorPauseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Animator_AnimatorPauseListener with @JavaLang.IsObject::{as_object}

///|
let m_animator_animator_pause_listener__on_animation_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator$AnimatorPauseListener", b"onAnimationPause", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorPauseListener#onAnimationPause(android.animation.Animator)>
pub fn[T : IsAnimator] Animator_AnimatorPauseListener::on_animation_pause(
  self : Animator_AnimatorPauseListener,
  arg0 : T,
) -> Unit {
  m_animator_animator_pause_listener__on_animation_pause.invoke_void_obj(
    self.0,
    arg0.as_animator().as_jobject(),
  )
}

///|
let m_animator_animator_pause_listener__on_animation_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator$AnimatorPauseListener", b"onAnimationResume", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorPauseListener#onAnimationResume(android.animation.Animator)>
pub fn[T : IsAnimator] Animator_AnimatorPauseListener::on_animation_resume(
  self : Animator_AnimatorPauseListener,
  arg0 : T,
) -> Unit {
  m_animator_animator_pause_listener__on_animation_resume.invoke_void_obj(
    self.0,
    arg0.as_animator().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Animator_AnimatorPauseListener::cast(
  obj : T,
) -> Animator_AnimatorPauseListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.animation.Animator$AnimatorPauseListener`.
pub fn Animator_AnimatorPauseListener::implement(
  on_animation_pause? : (Animator) -> Unit raise?,
  on_animation_resume? : (Animator) -> Unit raise?,
) -> Animator_AnimatorPauseListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/animation/Animator$AnimatorPauseListener"],
    (__sig, __args) => {
      if __sig == "onAnimationPause(Landroid/animation/Animator;)V" &&
        __args.length() >= 1 {
        match on_animation_pause {
          None => None
          Some(__cb) => {
            let __a0 : Animator = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Animator::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Animator::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onAnimationResume(Landroid/animation/Animator;)V" &&
        __args.length() >= 1 {
        match on_animation_resume {
          None => None
          Some(__cb) => {
            let __a0 : Animator = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Animator::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Animator::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  Animator_AnimatorPauseListener::from_jobject(__proxy)
}
