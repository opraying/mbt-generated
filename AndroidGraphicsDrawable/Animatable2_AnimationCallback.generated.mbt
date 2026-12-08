///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2.AnimationCallback>
/// java: android.graphics.drawable.Animatable2$AnimationCallback
pub struct Animatable2_AnimationCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Animatable2_AnimationCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Animatable2_AnimationCallback with fn from_jobject(
  obj,
) {
  Animatable2_AnimationCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for Animatable2_AnimationCallback with fn static_class_name() {
  Some(b"android/graphics/drawable/Animatable2$AnimationCallback")
}

///|
pub impl Eq for Animatable2_AnimationCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Animatable2_AnimationCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Animatable2_AnimationCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Animatable2_AnimationCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Animatable2_AnimationCallback with Eq::{equal, not_equal}

///|
pub extend Animatable2_AnimationCallback with Hash::{hash_combine, hash}

///|
pub extend Animatable2_AnimationCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for Animatable2_AnimationCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Animatable2_AnimationCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Animatable2_AnimationCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimatable2_AnimationCallback {
  fn as_animatable2_animation_callback(Self) -> Animatable2_AnimationCallback
}

///|
pub impl IsAnimatable2_AnimationCallback for Animatable2_AnimationCallback with fn as_animatable2_animation_callback(
  self,
) {
  self
}

///|
pub extend Animatable2_AnimationCallback with IsAnimatable2_AnimationCallback::{
  as_animatable2_animation_callback,
}

///|
pub impl @JavaLang.IsObject for Animatable2_AnimationCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Animatable2_AnimationCallback with @JavaLang.IsObject::{as_object}

///|
let m_animatable2_animation_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Animatable2$AnimationCallback", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2.AnimationCallback#AnimationCallback()>
pub fn Animatable2_AnimationCallback::new() -> Animatable2_AnimationCallback {
  let made = m_animatable2_animation_callback__new.invoke_new_0()
  match made {
    Some(obj) => Animatable2_AnimationCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Animatable2_AnimationCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_animatable2_animation_callback__on_animation_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Animatable2$AnimationCallback", b"onAnimationEnd",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Called when the animation ends.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2.AnimationCallback#onAnimationEnd(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] Animatable2_AnimationCallback::on_animation_end(
  self : Animatable2_AnimationCallback,
  drawable : T,
) -> Unit {
  m_animatable2_animation_callback__on_animation_end.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_animatable2_animation_callback__on_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Animatable2$AnimationCallback", b"onAnimationStart",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Called when the animation starts.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable2.AnimationCallback#onAnimationStart(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] Animatable2_AnimationCallback::on_animation_start(
  self : Animatable2_AnimationCallback,
  drawable : T,
) -> Unit {
  m_animatable2_animation_callback__on_animation_start.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Animatable2_AnimationCallback::cast(
  obj : T,
) -> Animatable2_AnimationCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
