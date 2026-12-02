/// Implement this interface if you want to create an animated drawable that extends `android.graphics.drawable.Drawable Drawable`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.Callback>
/// java: android.graphics.drawable.Drawable$Callback
pub struct Drawable_Callback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Drawable_Callback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Drawable_Callback with from_jobject(obj) {
  Drawable_Callback(obj)
}

pub impl @JniRuntime.JavaObject for Drawable_Callback with static_class_name() {
  Some(b"android/graphics/drawable/Drawable$Callback")
}

pub impl Eq for Drawable_Callback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Drawable_Callback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Drawable_Callback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Drawable_Callback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Drawable_Callback with Eq::{equal, not_equal}

pub extend Drawable_Callback with Hash::{hash_combine, hash}

pub extend Drawable_Callback with Show::{output, to_string}

pub impl @debug.Debug for Drawable_Callback with to_repr(self) {
  @debug.Repr::opaque_("Drawable_Callback", @debug.Repr::literal(self.0.to_string()))
}

pub extend Drawable_Callback with @debug.Debug::{to_repr}

pub(open) trait IsDrawable_Callback {
  as_drawable_callback(Self) -> Drawable_Callback
}

pub impl IsDrawable_Callback for Drawable_Callback with as_drawable_callback(self) {
  self
}

pub extend Drawable_Callback with IsDrawable_Callback::{as_drawable_callback}

pub impl @JavaLang.IsObject for Drawable_Callback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Drawable_Callback with @JavaLang.IsObject::{as_object}

let m_drawable_callback__invalidate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/drawable/Drawable$Callback", b"invalidateDrawable", b"(Landroid/graphics/drawable/Drawable;)V", false)
/// Called when the drawable needs to be redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.Callback#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] Drawable_Callback::invalidate_drawable(self : Drawable_Callback, who : T) -> Unit {
  m_drawable_callback__invalidate_drawable.invoke_void_obj(self.0, who.as_drawable().as_jobject())
}

let m_drawable_callback__schedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/drawable/Drawable$Callback", b"scheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V", false)
/// A Drawable can call this to schedule the next frame of its animation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.Callback#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] Drawable_Callback::schedule_drawable(self : Drawable_Callback, who : T0, what : T1, when : Int64) -> Unit {
  let args = m_drawable_callback__schedule_drawable.borrow_args(3)
  let held0 = who.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_runnable().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, when)
  m_drawable_callback__schedule_drawable.invoke_void(self.0, args)
  m_drawable_callback__schedule_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_drawable_callback__unschedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/drawable/Drawable$Callback", b"unscheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V", false)
/// A Drawable can call this to unschedule an action previously scheduled with `#scheduleDrawable`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.Callback#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] Drawable_Callback::unschedule_drawable(self : Drawable_Callback, who : T0, what : T1) -> Unit {
  let args = m_drawable_callback__unschedule_drawable.borrow_args(2)
  let held0 = who.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_runnable().as_jobject()
  args.set_obj(1, held1)
  m_drawable_callback__unschedule_drawable.invoke_void(self.0, args)
  m_drawable_callback__unschedule_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] Drawable_Callback::cast(obj : T) -> Drawable_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

