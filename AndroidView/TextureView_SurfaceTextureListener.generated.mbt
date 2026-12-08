///|
/// This listener can be used to be notified when the surface texture associated with this texture view is available.
/// Docs: <https://developer.android.com/reference/android/view/TextureView.SurfaceTextureListener>
/// java: android.view.TextureView$SurfaceTextureListener
pub struct TextureView_SurfaceTextureListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextureView_SurfaceTextureListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextureView_SurfaceTextureListener with fn from_jobject(
  obj,
) {
  TextureView_SurfaceTextureListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextureView_SurfaceTextureListener with fn static_class_name() {
  Some(b"android/view/TextureView$SurfaceTextureListener")
}

///|
pub impl Eq for TextureView_SurfaceTextureListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextureView_SurfaceTextureListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextureView_SurfaceTextureListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextureView_SurfaceTextureListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextureView_SurfaceTextureListener with Eq::{equal, not_equal}

///|
pub extend TextureView_SurfaceTextureListener with Hash::{hash_combine, hash}

///|
pub extend TextureView_SurfaceTextureListener with Show::{output, to_string}

///|
pub impl @debug.Debug for TextureView_SurfaceTextureListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TextureView_SurfaceTextureListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextureView_SurfaceTextureListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextureView_SurfaceTextureListener {
  fn as_texture_view_surface_texture_listener(Self) -> TextureView_SurfaceTextureListener
}

///|
pub impl IsTextureView_SurfaceTextureListener for TextureView_SurfaceTextureListener with fn as_texture_view_surface_texture_listener(
  self,
) {
  self
}

///|
pub extend TextureView_SurfaceTextureListener with IsTextureView_SurfaceTextureListener::{
  as_texture_view_surface_texture_listener,
}

///|
pub impl @JavaLang.IsObject for TextureView_SurfaceTextureListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextureView_SurfaceTextureListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_texture_view_surface_texture_listener__on_surface_texture_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/TextureView$SurfaceTextureListener", b"onSurfaceTextureAvailable",
  b"(Landroid/graphics/SurfaceTexture;II)V", false,
)

///|
/// Invoked when a `TextureView`'s SurfaceTexture is ready for use.
/// Docs: <https://developer.android.com/reference/android/view/TextureView.SurfaceTextureListener#onSurfaceTextureAvailable(android.graphics.SurfaceTexture,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsSurfaceTexture] TextureView_SurfaceTextureListener::on_surface_texture_available(
  self : TextureView_SurfaceTextureListener,
  surface : T,
  width : Int32,
  height : Int32,
) -> Unit {
  m_texture_view_surface_texture_listener__on_surface_texture_available.invoke_void_obj_i32_i32(
    self.0,
    surface.as_surface_texture().as_jobject(),
    width,
    height,
  )
}

///|
let m_texture_view_surface_texture_listener__on_surface_texture_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/TextureView$SurfaceTextureListener", b"onSurfaceTextureDestroyed",
  b"(Landroid/graphics/SurfaceTexture;)Z", false,
)

///|
/// Invoked when the specified `SurfaceTexture` is about to be destroyed.
/// Docs: <https://developer.android.com/reference/android/view/TextureView.SurfaceTextureListener#onSurfaceTextureDestroyed(android.graphics.SurfaceTexture)>
pub fn[T : @AndroidGraphics.IsSurfaceTexture] TextureView_SurfaceTextureListener::on_surface_texture_destroyed(
  self : TextureView_SurfaceTextureListener,
  surface : T,
) -> Bool {
  let value = m_texture_view_surface_texture_listener__on_surface_texture_destroyed.invoke_bool_obj(
    self.0,
    surface.as_surface_texture().as_jobject(),
  )
  value
}

///|
let m_texture_view_surface_texture_listener__on_surface_texture_size_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/TextureView$SurfaceTextureListener", b"onSurfaceTextureSizeChanged",
  b"(Landroid/graphics/SurfaceTexture;II)V", false,
)

///|
/// Invoked when the `SurfaceTexture`'s buffers size changed.
/// Docs: <https://developer.android.com/reference/android/view/TextureView.SurfaceTextureListener#onSurfaceTextureSizeChanged(android.graphics.SurfaceTexture,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsSurfaceTexture] TextureView_SurfaceTextureListener::on_surface_texture_size_changed(
  self : TextureView_SurfaceTextureListener,
  surface : T,
  width : Int32,
  height : Int32,
) -> Unit {
  m_texture_view_surface_texture_listener__on_surface_texture_size_changed.invoke_void_obj_i32_i32(
    self.0,
    surface.as_surface_texture().as_jobject(),
    width,
    height,
  )
}

///|
let m_texture_view_surface_texture_listener__on_surface_texture_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/TextureView$SurfaceTextureListener", b"onSurfaceTextureUpdated",
  b"(Landroid/graphics/SurfaceTexture;)V", false,
)

///|
/// Invoked when the specified `SurfaceTexture` is updated through `SurfaceTexture#updateTexImage()`.
/// Docs: <https://developer.android.com/reference/android/view/TextureView.SurfaceTextureListener#onSurfaceTextureUpdated(android.graphics.SurfaceTexture)>
pub fn[T : @AndroidGraphics.IsSurfaceTexture] TextureView_SurfaceTextureListener::on_surface_texture_updated(
  self : TextureView_SurfaceTextureListener,
  surface : T,
) -> Unit {
  m_texture_view_surface_texture_listener__on_surface_texture_updated.invoke_void_obj(
    self.0,
    surface.as_surface_texture().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TextureView_SurfaceTextureListener::cast(
  obj : T,
) -> TextureView_SurfaceTextureListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.TextureView$SurfaceTextureListener`.
pub fn TextureView_SurfaceTextureListener::implement(
  on_surface_texture_available? : (
    @AndroidGraphics.SurfaceTexture,
    Int32,
    Int32,
  ) -> Unit raise?,
  on_surface_texture_size_changed? : (
    @AndroidGraphics.SurfaceTexture,
    Int32,
    Int32,
  ) -> Unit raise?,
  on_surface_texture_destroyed? : (@AndroidGraphics.SurfaceTexture) -> Bool raise?,
  on_surface_texture_updated? : (@AndroidGraphics.SurfaceTexture) -> Unit raise?,
) -> TextureView_SurfaceTextureListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/TextureView$SurfaceTextureListener"],
    (__sig, __args) => {
      if __sig ==
        "onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V" &&
        __args.length() >= 3 {
        match on_surface_texture_available {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphics.SurfaceTexture = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidGraphics.SurfaceTexture::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @AndroidGraphics.SurfaceTexture::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig ==
        "onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V" &&
        __args.length() >= 3 {
        match on_surface_texture_size_changed {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphics.SurfaceTexture = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidGraphics.SurfaceTexture::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @AndroidGraphics.SurfaceTexture::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig ==
        "onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z" &&
        __args.length() >= 1 {
        match on_surface_texture_destroyed {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidGraphics.SurfaceTexture = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidGraphics.SurfaceTexture::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @AndroidGraphics.SurfaceTexture::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig ==
        "onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V" &&
        __args.length() >= 1 {
        match on_surface_texture_updated {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphics.SurfaceTexture = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidGraphics.SurfaceTexture::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => @AndroidGraphics.SurfaceTexture::from_jobject(obj)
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
  TextureView_SurfaceTextureListener::from_jobject(__proxy)
}
