/// This listener can be used to be notified when the surface texture associated with this texture view is available.
/// Docs: <https://developer.android.com/reference/android/view/TextureView.SurfaceTextureListener>
/// java: android.view.TextureView$SurfaceTextureListener
pub struct TextureView_SurfaceTextureListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TextureView_SurfaceTextureListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TextureView_SurfaceTextureListener with from_jobject(obj) {
  TextureView_SurfaceTextureListener(obj)
}

pub impl @JniRuntime.JavaObject for TextureView_SurfaceTextureListener with static_class_name() {
  Some(b"android/view/TextureView$SurfaceTextureListener")
}

pub impl Eq for TextureView_SurfaceTextureListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TextureView_SurfaceTextureListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TextureView_SurfaceTextureListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TextureView_SurfaceTextureListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TextureView_SurfaceTextureListener with Eq::{equal, not_equal}

pub extend TextureView_SurfaceTextureListener with Hash::{hash_combine, hash}

pub extend TextureView_SurfaceTextureListener with Show::{output, to_string}

pub impl @debug.Debug for TextureView_SurfaceTextureListener with to_repr(self) {
  @debug.Repr::opaque_("TextureView_SurfaceTextureListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend TextureView_SurfaceTextureListener with @debug.Debug::{to_repr}

pub(open) trait IsTextureView_SurfaceTextureListener {
  as_texture_view_surface_texture_listener(Self) -> TextureView_SurfaceTextureListener
}

pub impl IsTextureView_SurfaceTextureListener for TextureView_SurfaceTextureListener with as_texture_view_surface_texture_listener(self) {
  self
}

pub extend TextureView_SurfaceTextureListener with IsTextureView_SurfaceTextureListener::{as_texture_view_surface_texture_listener}

pub impl @JavaLang.IsObject for TextureView_SurfaceTextureListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend TextureView_SurfaceTextureListener with @JavaLang.IsObject::{as_object}

let m_texture_view_surface_texture_listener__on_surface_texture_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/TextureView$SurfaceTextureListener", b"onSurfaceTextureAvailable", b"(Landroid/graphics/SurfaceTexture;II)V", false)
/// Invoked when a `TextureView`'s SurfaceTexture is ready for use.
/// Docs: <https://developer.android.com/reference/android/view/TextureView.SurfaceTextureListener#onSurfaceTextureAvailable(android.graphics.SurfaceTexture,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsSurfaceTexture] TextureView_SurfaceTextureListener::on_surface_texture_available(self : TextureView_SurfaceTextureListener, surface : T, width : Int, height : Int) -> Unit {
  let args = m_texture_view_surface_texture_listener__on_surface_texture_available.borrow_args(3)
  let held0 = surface.as_surface_texture().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  m_texture_view_surface_texture_listener__on_surface_texture_available.invoke_void(self.0, args)
  m_texture_view_surface_texture_listener__on_surface_texture_available.release_args()
  @JniRuntime.keepalive(held0)
}

let m_texture_view_surface_texture_listener__on_surface_texture_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/TextureView$SurfaceTextureListener", b"onSurfaceTextureDestroyed", b"(Landroid/graphics/SurfaceTexture;)Z", false)
/// Invoked when the specified `SurfaceTexture` is about to be destroyed.
/// Docs: <https://developer.android.com/reference/android/view/TextureView.SurfaceTextureListener#onSurfaceTextureDestroyed(android.graphics.SurfaceTexture)>
pub fn[T : @AndroidGraphics.IsSurfaceTexture] TextureView_SurfaceTextureListener::on_surface_texture_destroyed(self : TextureView_SurfaceTextureListener, surface : T) -> Bool {
  let value = m_texture_view_surface_texture_listener__on_surface_texture_destroyed.invoke_bool_obj(self.0, surface.as_surface_texture().as_jobject())
  value
}

let m_texture_view_surface_texture_listener__on_surface_texture_size_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/TextureView$SurfaceTextureListener", b"onSurfaceTextureSizeChanged", b"(Landroid/graphics/SurfaceTexture;II)V", false)
/// Invoked when the `SurfaceTexture`'s buffers size changed.
/// Docs: <https://developer.android.com/reference/android/view/TextureView.SurfaceTextureListener#onSurfaceTextureSizeChanged(android.graphics.SurfaceTexture,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsSurfaceTexture] TextureView_SurfaceTextureListener::on_surface_texture_size_changed(self : TextureView_SurfaceTextureListener, surface : T, width : Int, height : Int) -> Unit {
  let args = m_texture_view_surface_texture_listener__on_surface_texture_size_changed.borrow_args(3)
  let held0 = surface.as_surface_texture().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  m_texture_view_surface_texture_listener__on_surface_texture_size_changed.invoke_void(self.0, args)
  m_texture_view_surface_texture_listener__on_surface_texture_size_changed.release_args()
  @JniRuntime.keepalive(held0)
}

let m_texture_view_surface_texture_listener__on_surface_texture_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/TextureView$SurfaceTextureListener", b"onSurfaceTextureUpdated", b"(Landroid/graphics/SurfaceTexture;)V", false)
/// Invoked when the specified `SurfaceTexture` is updated through `SurfaceTexture#updateTexImage()`.
/// Docs: <https://developer.android.com/reference/android/view/TextureView.SurfaceTextureListener#onSurfaceTextureUpdated(android.graphics.SurfaceTexture)>
pub fn[T : @AndroidGraphics.IsSurfaceTexture] TextureView_SurfaceTextureListener::on_surface_texture_updated(self : TextureView_SurfaceTextureListener, surface : T) -> Unit {
  m_texture_view_surface_texture_listener__on_surface_texture_updated.invoke_void_obj(self.0, surface.as_surface_texture().as_jobject())
}

pub fn[T : @JniRuntime.JavaObject] TextureView_SurfaceTextureListener::cast(obj : T) -> TextureView_SurfaceTextureListener? {
  @JniRuntime.cast(obj.as_jobject())
}

