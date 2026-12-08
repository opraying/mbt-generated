///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener>
/// java: android.animation.Animator$AnimatorListener
pub struct Animator_AnimatorListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Animator_AnimatorListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Animator_AnimatorListener with fn from_jobject(
  obj,
) {
  Animator_AnimatorListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Animator_AnimatorListener with fn static_class_name() {
  Some(b"android/animation/Animator$AnimatorListener")
}

///|
pub impl Eq for Animator_AnimatorListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Animator_AnimatorListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Animator_AnimatorListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Animator_AnimatorListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Animator_AnimatorListener with Eq::{equal, not_equal}

///|
pub extend Animator_AnimatorListener with Hash::{hash_combine, hash}

///|
pub extend Animator_AnimatorListener with Show::{output, to_string}

///|
pub impl @debug.Debug for Animator_AnimatorListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Animator_AnimatorListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Animator_AnimatorListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimator_AnimatorListener {
  fn as_animator_animator_listener(Self) -> Animator_AnimatorListener
}

///|
pub impl IsAnimator_AnimatorListener for Animator_AnimatorListener with fn as_animator_animator_listener(
  self,
) {
  self
}

///|
pub extend Animator_AnimatorListener with IsAnimator_AnimatorListener::{
  as_animator_animator_listener,
}

///|
pub impl @JavaLang.IsObject for Animator_AnimatorListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Animator_AnimatorListener with @JavaLang.IsObject::{as_object}

///|
let m_animator_animator_listener__on_animation_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator$AnimatorListener", b"onAnimationCancel", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationCancel(android.animation.Animator)>
pub fn[T : IsAnimator] Animator_AnimatorListener::on_animation_cancel(
  self : Animator_AnimatorListener,
  animation : T,
) -> Unit {
  m_animator_animator_listener__on_animation_cancel.invoke_void_obj(
    self.0,
    animation.as_animator().as_jobject(),
  )
}

///|
let m_animator_animator_listener__on_animation_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator$AnimatorListener", b"onAnimationEnd", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationEnd(android.animation.Animator)>
pub fn[T : IsAnimator] Animator_AnimatorListener::on_animation_end(
  self : Animator_AnimatorListener,
  animation : T,
) -> Unit {
  m_animator_animator_listener__on_animation_end.invoke_void_obj(
    self.0,
    animation.as_animator().as_jobject(),
  )
}

///|
let m_animator_animator_listener__on_animation_end_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator$AnimatorListener", b"onAnimationEnd", b"(Landroid/animation/Animator;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationEnd(android.animation.Animator,%20boolean)>
pub fn[T : IsAnimator] Animator_AnimatorListener::on_animation_end_bool(
  self : Animator_AnimatorListener,
  animation : T,
  is_reverse : Bool,
) -> Unit {
  let args = m_animator_animator_listener__on_animation_end_bool.borrow_args(2)
  let held0 = animation.as_animator().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_reverse)
  m_animator_animator_listener__on_animation_end_bool.invoke_void(self.0, args)
  m_animator_animator_listener__on_animation_end_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_animator_animator_listener__on_animation_repeat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator$AnimatorListener", b"onAnimationRepeat", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationRepeat(android.animation.Animator)>
pub fn[T : IsAnimator] Animator_AnimatorListener::on_animation_repeat(
  self : Animator_AnimatorListener,
  animation : T,
) -> Unit {
  m_animator_animator_listener__on_animation_repeat.invoke_void_obj(
    self.0,
    animation.as_animator().as_jobject(),
  )
}

///|
let m_animator_animator_listener__on_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator$AnimatorListener", b"onAnimationStart", b"(Landroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationStart(android.animation.Animator)>
pub fn[T : IsAnimator] Animator_AnimatorListener::on_animation_start(
  self : Animator_AnimatorListener,
  animation : T,
) -> Unit {
  m_animator_animator_listener__on_animation_start.invoke_void_obj(
    self.0,
    animation.as_animator().as_jobject(),
  )
}

///|
let m_animator_animator_listener__on_animation_start_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/Animator$AnimatorListener", b"onAnimationStart", b"(Landroid/animation/Animator;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/Animator.AnimatorListener#onAnimationStart(android.animation.Animator,%20boolean)>
pub fn[T : IsAnimator] Animator_AnimatorListener::on_animation_start_bool(
  self : Animator_AnimatorListener,
  animation : T,
  is_reverse : Bool,
) -> Unit {
  let args = m_animator_animator_listener__on_animation_start_bool.borrow_args(
    2,
  )
  let held0 = animation.as_animator().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_reverse)
  m_animator_animator_listener__on_animation_start_bool.invoke_void(
    self.0,
    args,
  )
  m_animator_animator_listener__on_animation_start_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Animator_AnimatorListener::cast(
  obj : T,
) -> Animator_AnimatorListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.animation.Animator$AnimatorListener`.
pub fn Animator_AnimatorListener::implement(
  on_animation_start? : (Animator) -> Unit raise?,
  on_animation_end? : (Animator) -> Unit raise?,
  on_animation_cancel? : (Animator) -> Unit raise?,
  on_animation_repeat? : (Animator) -> Unit raise?,
) -> Animator_AnimatorListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/animation/Animator$AnimatorListener"],
    (__sig, __args) => {
      if __sig == "onAnimationStart(Landroid/animation/Animator;)V" &&
        __args.length() >= 1 {
        match on_animation_start {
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
      } else if __sig == "onAnimationEnd(Landroid/animation/Animator;)V" &&
        __args.length() >= 1 {
        match on_animation_end {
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
      } else if __sig == "onAnimationCancel(Landroid/animation/Animator;)V" &&
        __args.length() >= 1 {
        match on_animation_cancel {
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
      } else if __sig == "onAnimationRepeat(Landroid/animation/Animator;)V" &&
        __args.length() >= 1 {
        match on_animation_repeat {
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
  Animator_AnimatorListener::from_jobject(__proxy)
}
