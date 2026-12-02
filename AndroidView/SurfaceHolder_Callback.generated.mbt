/// A client may implement this interface to receive information about changes to the surface.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback>
/// java: android.view.SurfaceHolder$Callback
pub struct SurfaceHolder_Callback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SurfaceHolder_Callback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SurfaceHolder_Callback with from_jobject(obj) {
  SurfaceHolder_Callback(obj)
}

pub impl @JniRuntime.JavaObject for SurfaceHolder_Callback with static_class_name() {
  Some(b"android/view/SurfaceHolder$Callback")
}

pub impl Eq for SurfaceHolder_Callback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SurfaceHolder_Callback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SurfaceHolder_Callback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SurfaceHolder_Callback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SurfaceHolder_Callback with Eq::{equal, not_equal}

pub extend SurfaceHolder_Callback with Hash::{hash_combine, hash}

pub extend SurfaceHolder_Callback with Show::{output, to_string}

pub impl @debug.Debug for SurfaceHolder_Callback with to_repr(self) {
  @debug.Repr::opaque_("SurfaceHolder_Callback", @debug.Repr::literal(self.0.to_string()))
}

pub extend SurfaceHolder_Callback with @debug.Debug::{to_repr}

pub(open) trait IsSurfaceHolder_Callback {
  as_surface_holder_callback(Self) -> SurfaceHolder_Callback
}

pub impl IsSurfaceHolder_Callback for SurfaceHolder_Callback with as_surface_holder_callback(self) {
  self
}

pub extend SurfaceHolder_Callback with IsSurfaceHolder_Callback::{as_surface_holder_callback}

pub impl @JavaLang.IsObject for SurfaceHolder_Callback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SurfaceHolder_Callback with @JavaLang.IsObject::{as_object}

let m_surface_holder_callback__surface_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceHolder$Callback", b"surfaceChanged", b"(Landroid/view/SurfaceHolder;III)V", false)
/// This is called immediately after any structural changes (format or size) have been made to the surface.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback#surfaceChanged(android.view.SurfaceHolder,%20int,%20int,%20int)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback::surface_changed(self : SurfaceHolder_Callback, holder : T, format : Int, width : Int, height : Int) -> Unit {
  let args = m_surface_holder_callback__surface_changed.borrow_args(4)
  let held0 = holder.as_surface_holder().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  args.set_i32(2, width)
  args.set_i32(3, height)
  m_surface_holder_callback__surface_changed.invoke_void(self.0, args)
  m_surface_holder_callback__surface_changed.release_args()
  @JniRuntime.keepalive(held0)
}

let m_surface_holder_callback__surface_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceHolder$Callback", b"surfaceCreated", b"(Landroid/view/SurfaceHolder;)V", false)
/// This is called immediately after the surface is first created.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback#surfaceCreated(android.view.SurfaceHolder)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback::surface_created(self : SurfaceHolder_Callback, holder : T) -> Unit {
  m_surface_holder_callback__surface_created.invoke_void_obj(self.0, holder.as_surface_holder().as_jobject())
}

let m_surface_holder_callback__surface_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/SurfaceHolder$Callback", b"surfaceDestroyed", b"(Landroid/view/SurfaceHolder;)V", false)
/// This is called immediately before a surface is being destroyed.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback#surfaceDestroyed(android.view.SurfaceHolder)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback::surface_destroyed(self : SurfaceHolder_Callback, holder : T) -> Unit {
  m_surface_holder_callback__surface_destroyed.invoke_void_obj(self.0, holder.as_surface_holder().as_jobject())
}

pub fn[T : @JniRuntime.JavaObject] SurfaceHolder_Callback::cast(obj : T) -> SurfaceHolder_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

