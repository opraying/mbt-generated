/// Additional callbacks that can be received for `Callback`.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback2>
/// java: android.view.SurfaceHolder$Callback2
pub struct SurfaceHolder_Callback2(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SurfaceHolder_Callback2 with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SurfaceHolder_Callback2 with from_jobject(obj) {
  SurfaceHolder_Callback2(obj)
}

pub impl @JniRuntime.JavaObject for SurfaceHolder_Callback2 with static_class_name() {
  Some(b"android/view/SurfaceHolder$Callback2")
}

pub impl Eq for SurfaceHolder_Callback2 with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SurfaceHolder_Callback2 with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SurfaceHolder_Callback2 with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SurfaceHolder_Callback2 with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SurfaceHolder_Callback2 with Eq::{equal, not_equal}

pub extend SurfaceHolder_Callback2 with Hash::{hash_combine, hash}

pub extend SurfaceHolder_Callback2 with Show::{output, to_string}

pub impl @debug.Debug for SurfaceHolder_Callback2 with to_repr(self) {
  @debug.Repr::opaque_("SurfaceHolder_Callback2", @debug.Repr::literal(self.0.to_string()))
}

pub extend SurfaceHolder_Callback2 with @debug.Debug::{to_repr}

pub(open) trait IsSurfaceHolder_Callback2 {
  as_surface_holder_callback2(Self) -> SurfaceHolder_Callback2
}

pub impl IsSurfaceHolder_Callback2 for SurfaceHolder_Callback2 with as_surface_holder_callback2(self) {
  self
}

pub extend SurfaceHolder_Callback2 with IsSurfaceHolder_Callback2::{as_surface_holder_callback2}

pub impl IsSurfaceHolder_Callback for SurfaceHolder_Callback2 with as_surface_holder_callback(self) {
  SurfaceHolder_Callback::from_jobject(self.0)
}

pub extend SurfaceHolder_Callback2 with IsSurfaceHolder_Callback::{as_surface_holder_callback}

pub impl @JavaLang.IsObject for SurfaceHolder_Callback2 with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SurfaceHolder_Callback2 with @JavaLang.IsObject::{as_object}

let m_surface_holder_callback2__surface_redraw_needed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceHolder$Callback2", b"surfaceRedrawNeeded", b"(Landroid/view/SurfaceHolder;)V", false)
/// Called when the application needs to redraw the content of its surface, after it is resized or for some other reason.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback2#surfaceRedrawNeeded(android.view.SurfaceHolder)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback2::surface_redraw_needed(self : SurfaceHolder_Callback2, holder : T) -> Unit {
  m_surface_holder_callback2__surface_redraw_needed.invoke_void_obj(self.0, holder.as_surface_holder().as_jobject())
}

let m_surface_holder_callback2__surface_redraw_needed_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceHolder$Callback2", b"surfaceRedrawNeededAsync", b"(Landroid/view/SurfaceHolder;Ljava/lang/Runnable;)V", false)
/// An alternative to surfaceRedrawNeeded where it is not required to block until the redraw is complete.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback2#surfaceRedrawNeededAsync(android.view.SurfaceHolder,%20java.lang.Runnable)>
pub fn[T0 : IsSurfaceHolder, T1 : @JavaLang.IsRunnable] SurfaceHolder_Callback2::surface_redraw_needed_async(self : SurfaceHolder_Callback2, holder : T0, drawing_finished : T1) -> Unit {
  let args = m_surface_holder_callback2__surface_redraw_needed_async.borrow_args(2)
  let held0 = holder.as_surface_holder().as_jobject()
  args.set_obj(0, held0)
  let held1 = drawing_finished.as_runnable().as_jobject()
  args.set_obj(1, held1)
  m_surface_holder_callback2__surface_redraw_needed_async.invoke_void(self.0, args)
  m_surface_holder_callback2__surface_redraw_needed_async.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] SurfaceHolder_Callback2::cast(obj : T) -> SurfaceHolder_Callback2? {
  @JniRuntime.cast(obj.as_jobject())
}

/// This is called immediately after the surface is first created.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback#surfaceCreated(android.view.SurfaceHolder)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback2::surface_created(self : SurfaceHolder_Callback2, holder : T) -> Unit {
  self.as_surface_holder_callback().surface_created(holder)
}

/// This is called immediately after any structural changes (format or size) have been made to the surface.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback#surfaceChanged(android.view.SurfaceHolder,%20int,%20int,%20int)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback2::surface_changed(self : SurfaceHolder_Callback2, holder : T, format : Int, width : Int, height : Int) -> Unit {
  self.as_surface_holder_callback().surface_changed(holder, format, width, height)
}

/// This is called immediately before a surface is being destroyed.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback#surfaceDestroyed(android.view.SurfaceHolder)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback2::surface_destroyed(self : SurfaceHolder_Callback2, holder : T) -> Unit {
  self.as_surface_holder_callback().surface_destroyed(holder)
}

