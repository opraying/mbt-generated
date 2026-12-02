/// Abstract class that drawables supporting animations and callbacks should extend.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2>
/// java: android.graphics.drawable.Animatable2
pub struct Animatable2(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Animatable2 with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Animatable2 with from_jobject(obj) {
  Animatable2(obj)
}

pub impl @JniRuntime.JavaObject for Animatable2 with static_class_name() {
  Some(b"android/graphics/drawable/Animatable2")
}

pub impl Eq for Animatable2 with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Animatable2 with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Animatable2 with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Animatable2 with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Animatable2 with Eq::{equal, not_equal}

pub extend Animatable2 with Hash::{hash_combine, hash}

pub extend Animatable2 with Show::{output, to_string}

pub impl @debug.Debug for Animatable2 with to_repr(self) {
  @debug.Repr::opaque_("Animatable2", @debug.Repr::literal(self.0.to_string()))
}

pub extend Animatable2 with @debug.Debug::{to_repr}

pub(open) trait IsAnimatable2 {
  as_animatable2(Self) -> Animatable2
}

pub impl IsAnimatable2 for Animatable2 with as_animatable2(self) {
  self
}

pub extend Animatable2 with IsAnimatable2::{as_animatable2}

pub impl IsAnimatable for Animatable2 with as_animatable(self) {
  Animatable::from_jobject(self.0)
}

pub extend Animatable2 with IsAnimatable::{as_animatable}

pub impl @JavaLang.IsObject for Animatable2 with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Animatable2 with @JavaLang.IsObject::{as_object}

let m_animatable2__clear_animation_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/drawable/Animatable2", b"clearAnimationCallbacks", b"()V", false)
/// Removes all existing animation callbacks.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2#clearAnimationCallbacks()>
pub fn Animatable2::clear_animation_callbacks(self : Animatable2) -> Unit {
  m_animatable2__clear_animation_callbacks.invoke_void_0(self.0)
}

let m_animatable2__register_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/drawable/Animatable2", b"registerAnimationCallback", b"(Landroid/graphics/drawable/Animatable2$AnimationCallback;)V", false)
/// Adds a callback to listen to the animation events.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2#registerAnimationCallback(android.graphics.drawable.Animatable2.AnimationCallback)>
pub fn[T : IsAnimatable2_AnimationCallback] Animatable2::register_animation_callback(self : Animatable2, callback : T) -> Unit {
  m_animatable2__register_animation_callback.invoke_void_obj(self.0, callback.as_animatable2_animation_callback().as_jobject())
}

let m_animatable2__unregister_animation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/drawable/Animatable2", b"unregisterAnimationCallback", b"(Landroid/graphics/drawable/Animatable2$AnimationCallback;)Z", false)
/// Removes the specified animation callback.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2#unregisterAnimationCallback(android.graphics.drawable.Animatable2.AnimationCallback)>
pub fn[T : IsAnimatable2_AnimationCallback] Animatable2::unregister_animation_callback(self : Animatable2, callback : T) -> Bool {
  let value = m_animatable2__unregister_animation_callback.invoke_bool_obj(self.0, callback.as_animatable2_animation_callback().as_jobject())
  value
}

pub fn[T : @JniRuntime.JavaObject] Animatable2::cast(obj : T) -> Animatable2? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Starts the drawable's animation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable#start()>
pub fn Animatable2::start(self : Animatable2) -> Unit {
  self.as_animatable().start()
}

/// Stops the drawable's animation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable#stop()>
pub fn Animatable2::stop(self : Animatable2) -> Unit {
  self.as_animatable().stop()
}

/// Indicates whether the animation is running.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable#isRunning()>
pub fn Animatable2::is_running(self : Animatable2) -> Bool {
  self.as_animatable().is_running()
}

