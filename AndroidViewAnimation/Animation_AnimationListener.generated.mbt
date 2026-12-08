///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation.AnimationListener>
/// java: android.view.animation.Animation$AnimationListener
pub struct Animation_AnimationListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Animation_AnimationListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Animation_AnimationListener with fn from_jobject(
  obj,
) {
  Animation_AnimationListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Animation_AnimationListener with fn static_class_name() {
  Some(b"android/view/animation/Animation$AnimationListener")
}

///|
pub impl Eq for Animation_AnimationListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Animation_AnimationListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Animation_AnimationListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Animation_AnimationListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Animation_AnimationListener with Eq::{equal, not_equal}

///|
pub extend Animation_AnimationListener with Hash::{hash_combine, hash}

///|
pub extend Animation_AnimationListener with Show::{output, to_string}

///|
pub impl @debug.Debug for Animation_AnimationListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Animation_AnimationListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Animation_AnimationListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimation_AnimationListener {
  fn as_animation_animation_listener(Self) -> Animation_AnimationListener
}

///|
pub impl IsAnimation_AnimationListener for Animation_AnimationListener with fn as_animation_animation_listener(
  self,
) {
  self
}

///|
pub extend Animation_AnimationListener with IsAnimation_AnimationListener::{
  as_animation_animation_listener,
}

///|
pub impl @JavaLang.IsObject for Animation_AnimationListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Animation_AnimationListener with @JavaLang.IsObject::{as_object}

///|
let m_animation_animation_listener__on_animation_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation$AnimationListener", b"onAnimationEnd", b"(Landroid/view/animation/Animation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation.AnimationListener#onAnimationEnd(android.view.animation.Animation)>
pub fn[T : IsAnimation] Animation_AnimationListener::on_animation_end(
  self : Animation_AnimationListener,
  arg0 : T,
) -> Unit {
  m_animation_animation_listener__on_animation_end.invoke_void_obj(
    self.0,
    arg0.as_animation().as_jobject(),
  )
}

///|
let m_animation_animation_listener__on_animation_repeat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation$AnimationListener", b"onAnimationRepeat", b"(Landroid/view/animation/Animation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation.AnimationListener#onAnimationRepeat(android.view.animation.Animation)>
pub fn[T : IsAnimation] Animation_AnimationListener::on_animation_repeat(
  self : Animation_AnimationListener,
  arg0 : T,
) -> Unit {
  m_animation_animation_listener__on_animation_repeat.invoke_void_obj(
    self.0,
    arg0.as_animation().as_jobject(),
  )
}

///|
let m_animation_animation_listener__on_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/Animation$AnimationListener", b"onAnimationStart", b"(Landroid/view/animation/Animation;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/Animation.AnimationListener#onAnimationStart(android.view.animation.Animation)>
pub fn[T : IsAnimation] Animation_AnimationListener::on_animation_start(
  self : Animation_AnimationListener,
  arg0 : T,
) -> Unit {
  m_animation_animation_listener__on_animation_start.invoke_void_obj(
    self.0,
    arg0.as_animation().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Animation_AnimationListener::cast(
  obj : T,
) -> Animation_AnimationListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.animation.Animation$AnimationListener`.
pub fn Animation_AnimationListener::implement(
  on_animation_start? : (Animation?) -> Unit raise?,
  on_animation_end? : (Animation?) -> Unit raise?,
  on_animation_repeat? : (Animation?) -> Unit raise?,
) -> Animation_AnimationListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/animation/Animation$AnimationListener"],
    (__sig, __args) => {
      if __sig == "onAnimationStart(Landroid/view/animation/Animation;)V" &&
        __args.length() >= 1 {
        match on_animation_start {
          None => None
          Some(__cb) => {
            let __a0 : Animation? = match __args[0] {
              None => None
              Some(obj) => Some(Animation::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onAnimationEnd(Landroid/view/animation/Animation;)V" &&
        __args.length() >= 1 {
        match on_animation_end {
          None => None
          Some(__cb) => {
            let __a0 : Animation? = match __args[0] {
              None => None
              Some(obj) => Some(Animation::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onAnimationRepeat(Landroid/view/animation/Animation;)V" &&
        __args.length() >= 1 {
        match on_animation_repeat {
          None => None
          Some(__cb) => {
            let __a0 : Animation? = match __args[0] {
              None => None
              Some(obj) => Some(Animation::from_jobject(obj))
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
  Animation_AnimationListener::from_jobject(__proxy)
}
