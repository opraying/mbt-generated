///|
/// Abstract class that drawables supporting animations and callbacks should extend.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2>
/// java: android.graphics.drawable.Animatable2
pub struct Animatable2(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Animatable2 with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Animatable2 with fn from_jobject(obj) {
  Animatable2(obj)
}

///|
pub impl @JniRuntime.JavaObject for Animatable2 with fn static_class_name() {
  Some(b"android/graphics/drawable/Animatable2")
}

///|
pub impl Eq for Animatable2 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Animatable2 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Animatable2 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Animatable2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Animatable2 with Eq::{equal, not_equal}

///|
pub extend Animatable2 with Hash::{hash_combine, hash}

///|
pub extend Animatable2 with Show::{output, to_string}

///|
pub impl @debug.Debug for Animatable2 with fn to_repr(self) {
  @debug.Repr::opaque_("Animatable2", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Animatable2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimatable2 {
  fn as_animatable2(Self) -> Animatable2
}

///|
pub impl IsAnimatable2 for Animatable2 with fn as_animatable2(self) {
  self
}

///|
pub extend Animatable2 with IsAnimatable2::{as_animatable2}

///|
pub impl IsAnimatable for Animatable2 with fn as_animatable(self) {
  Animatable::from_jobject(self.0)
}

///|
pub extend Animatable2 with IsAnimatable::{as_animatable}

///|
pub impl @JavaLang.IsObject for Animatable2 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Animatable2 with @JavaLang.IsObject::{as_object}

///|
let m_animatable2__clear_animation_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Animatable2", b"clearAnimationCallbacks", b"()V", false,
)

///|
/// Removes all existing animation callbacks.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2#clearAnimationCallbacks()>
pub fn Animatable2::clear_animation_callbacks(self : Animatable2) -> Unit {
  m_animatable2__clear_animation_callbacks.invoke_void_0(self.0)
}

///|
let m_animatable2__register_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Animatable2", b"registerAnimationCallback", b"(Landroid/graphics/drawable/Animatable2$AnimationCallback;)V",
  false,
)

///|
/// Adds a callback to listen to the animation events.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2#registerAnimationCallback(android.graphics.drawable.Animatable2.AnimationCallback)>
pub fn[T : IsAnimatable2_AnimationCallback] Animatable2::register_animation_callback(
  self : Animatable2,
  callback : T,
) -> Unit {
  m_animatable2__register_animation_callback.invoke_void_obj(
    self.0,
    callback.as_animatable2_animation_callback().as_jobject(),
  )
}

///|
let m_animatable2__unregister_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Animatable2", b"unregisterAnimationCallback", b"(Landroid/graphics/drawable/Animatable2$AnimationCallback;)Z",
  false,
)

///|
/// Removes the specified animation callback.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2#unregisterAnimationCallback(android.graphics.drawable.Animatable2.AnimationCallback)>
pub fn[T : IsAnimatable2_AnimationCallback] Animatable2::unregister_animation_callback(
  self : Animatable2,
  callback : T,
) -> Bool {
  let value = m_animatable2__unregister_animation_callback.invoke_bool_obj(
    self.0,
    callback.as_animatable2_animation_callback().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Animatable2::cast(obj : T) -> Animatable2? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Starts the drawable's animation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable#start()>
pub fn Animatable2::start(self : Animatable2) -> Unit {
  self.as_animatable().start()
}

///|
/// Stops the drawable's animation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable#stop()>
pub fn Animatable2::stop(self : Animatable2) -> Unit {
  self.as_animatable().stop()
}

///|
/// Indicates whether the animation is running.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable#isRunning()>
pub fn Animatable2::is_running(self : Animatable2) -> Bool {
  self.as_animatable().is_running()
}

///|
/// Proxy implementing `android.graphics.drawable.Animatable2`.
pub fn Animatable2::implement(
  register_animation_callback? : (Animatable2_AnimationCallback) -> Unit raise?,
  unregister_animation_callback? : (Animatable2_AnimationCallback) -> Bool raise?,
  clear_animation_callbacks? : () -> Unit raise?,
  start? : () -> Unit raise?,
  stop? : () -> Unit raise?,
  is_running? : () -> Bool raise?,
) -> Animatable2 raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/graphics/drawable/Animatable2"],
    (__sig, __args) => {
      if __sig ==
        "registerAnimationCallback(Landroid/graphics/drawable/Animatable2$AnimationCallback;)V" &&
        __args.length() >= 1 {
        match register_animation_callback {
          None => None
          Some(__cb) => {
            let __a0 : Animatable2_AnimationCallback = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Animatable2_AnimationCallback::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => Animatable2_AnimationCallback::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "unregisterAnimationCallback(Landroid/graphics/drawable/Animatable2$AnimationCallback;)Z" &&
        __args.length() >= 1 {
        match unregister_animation_callback {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : Animatable2_AnimationCallback = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Animatable2_AnimationCallback::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => Animatable2_AnimationCallback::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "clearAnimationCallbacks()V" {
        match clear_animation_callbacks {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "start()V" {
        match start {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "stop()V" {
        match stop {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "isRunning()Z" {
        match is_running {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  Animatable2::from_jobject(__proxy)
}
