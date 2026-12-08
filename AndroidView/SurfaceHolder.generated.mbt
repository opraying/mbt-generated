///|
/// Abstract interface to someone holding a display surface.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder>
/// java: android.view.SurfaceHolder
pub struct SurfaceHolder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceHolder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceHolder with fn from_jobject(obj) {
  SurfaceHolder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceHolder with fn static_class_name() {
  Some(b"android/view/SurfaceHolder")
}

///|
pub impl Eq for SurfaceHolder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceHolder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceHolder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceHolder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceHolder with Eq::{equal, not_equal}

///|
pub extend SurfaceHolder with Hash::{hash_combine, hash}

///|
pub extend SurfaceHolder with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceHolder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SurfaceHolder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceHolder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceHolder {
  fn as_surface_holder(Self) -> SurfaceHolder
}

///|
pub impl IsSurfaceHolder for SurfaceHolder with fn as_surface_holder(self) {
  self
}

///|
pub extend SurfaceHolder with IsSurfaceHolder::{as_surface_holder}

///|
pub impl @JavaLang.IsObject for SurfaceHolder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceHolder with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#SURFACE_TYPE_GPU>
pub const SurfaceHolder_SURFACE_TYPE_GPU : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#SURFACE_TYPE_HARDWARE>
pub const SurfaceHolder_SURFACE_TYPE_HARDWARE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#SURFACE_TYPE_NORMAL>
pub const SurfaceHolder_SURFACE_TYPE_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#SURFACE_TYPE_PUSH_BUFFERS>
pub const SurfaceHolder_SURFACE_TYPE_PUSH_BUFFERS : Int32 = 3

///|
let m_surface_holder__add_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"addCallback", b"(Landroid/view/SurfaceHolder$Callback;)V",
  false,
)

///|
/// Add a Callback interface for this holder.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#addCallback(android.view.SurfaceHolder.Callback)>
pub fn[T : IsSurfaceHolder_Callback] SurfaceHolder::add_callback(
  self : SurfaceHolder,
  callback : T,
) -> Unit {
  m_surface_holder__add_callback.invoke_void_obj(
    self.0,
    callback.as_surface_holder_callback().as_jobject(),
  )
}

///|
let m_surface_holder__is_creating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"isCreating", b"()Z", false,
)

///|
/// Use this method to find out if the surface is in the process of being created from Callback methods.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#isCreating()>
pub fn SurfaceHolder::is_creating(self : SurfaceHolder) -> Bool {
  let value = m_surface_holder__is_creating.invoke_bool_0(self.0)
  value
}

///|
let m_surface_holder__lock_canvas : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"lockCanvas", b"()Landroid/graphics/Canvas;", false,
)

///|
/// Start editing the pixels in the surface.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#lockCanvas()>
pub fn SurfaceHolder::lock_canvas(
  self : SurfaceHolder,
) -> @AndroidGraphics.Canvas? {
  let value = m_surface_holder__lock_canvas.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Canvas::from_jobject(obj))
  }
}

///|
let m_surface_holder__lock_canvas_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"lockCanvas", b"(Landroid/graphics/Rect;)Landroid/graphics/Canvas;",
  false,
)

///|
/// Just like `#lockCanvas()` but allows specification of a dirty rectangle.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#lockCanvas(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SurfaceHolder::lock_canvas_rect(
  self : SurfaceHolder,
  dirty : T,
) -> @AndroidGraphics.Canvas? {
  let value = m_surface_holder__lock_canvas_rect.invoke_obj_obj(
    self.0,
    dirty.as_rect().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Canvas::from_jobject(obj))
  }
}

///|
let m_surface_holder__lock_hardware_canvas : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"lockHardwareCanvas", b"()Landroid/graphics/Canvas;",
  false,
)

///|
/// Just like `#lockCanvas()` but the returned canvas is hardware-accelerated.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#lockHardwareCanvas()>
pub fn SurfaceHolder::lock_hardware_canvas(
  self : SurfaceHolder,
) -> @AndroidGraphics.Canvas? {
  let value = m_surface_holder__lock_hardware_canvas.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Canvas::from_jobject(obj))
  }
}

///|
let m_surface_holder__remove_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"removeCallback", b"(Landroid/view/SurfaceHolder$Callback;)V",
  false,
)

///|
/// Removes a previously added Callback interface from this holder.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#removeCallback(android.view.SurfaceHolder.Callback)>
pub fn[T : IsSurfaceHolder_Callback] SurfaceHolder::remove_callback(
  self : SurfaceHolder,
  callback : T,
) -> Unit {
  m_surface_holder__remove_callback.invoke_void_obj(
    self.0,
    callback.as_surface_holder_callback().as_jobject(),
  )
}

///|
let m_surface_holder__set_fixed_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"setFixedSize", b"(II)V", false,
)

///|
/// Make the surface a fixed size.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#setFixedSize(int,%20int)>
pub fn SurfaceHolder::set_fixed_size(
  self : SurfaceHolder,
  width : Int32,
  height : Int32,
) -> Unit {
  m_surface_holder__set_fixed_size.invoke_void_i32_i32(self.0, width, height)
}

///|
let m_surface_holder__set_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"setFormat", b"(I)V", false,
)

///|
/// Set the desired PixelFormat of the surface.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#setFormat(int)>
pub fn SurfaceHolder::set_format(self : SurfaceHolder, format : Int32) -> Unit {
  m_surface_holder__set_format.invoke_void_i32(self.0, format)
}

///|
let m_surface_holder__set_keep_screen_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"setKeepScreenOn", b"(Z)V", false,
)

///|
/// Enable or disable option to keep the screen turned on while this surface is displayed.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#setKeepScreenOn(boolean)>
pub fn SurfaceHolder::set_keep_screen_on(
  self : SurfaceHolder,
  screen_on : Bool,
) -> Unit {
  m_surface_holder__set_keep_screen_on.invoke_void_bool(self.0, screen_on)
}

///|
let m_surface_holder__set_size_from_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"setSizeFromLayout", b"()V", false,
)

///|
/// Allow the surface to resized based on layout of its container (this is the default).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#setSizeFromLayout()>
pub fn SurfaceHolder::set_size_from_layout(self : SurfaceHolder) -> Unit {
  m_surface_holder__set_size_from_layout.invoke_void_0(self.0)
}

///|
let m_surface_holder__set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"setType", b"(I)V", false,
)

///|
/// Sets the surface's type.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#setType(int)>
pub fn SurfaceHolder::set_type(self : SurfaceHolder, type_ : Int32) -> Unit {
  m_surface_holder__set_type.invoke_void_i32(self.0, type_)
}

///|
let m_surface_holder__surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"getSurface", b"()Landroid/view/Surface;", false,
)

///|
/// Direct access to the surface object.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#getSurface()>
pub fn SurfaceHolder::surface(self : SurfaceHolder) -> Surface? {
  let value = m_surface_holder__surface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Surface::from_jobject(obj))
  }
}

///|
let m_surface_holder__surface_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"getSurfaceFrame", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Retrieve the current size of the surface.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#getSurfaceFrame()>
pub fn SurfaceHolder::surface_frame(
  self : SurfaceHolder,
) -> @AndroidGraphics.Rect? {
  let value = m_surface_holder__surface_frame.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_surface_holder__unlock_canvas_and_post : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder", b"unlockCanvasAndPost", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Finish editing pixels in the surface.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder#unlockCanvasAndPost(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] SurfaceHolder::unlock_canvas_and_post(
  self : SurfaceHolder,
  canvas : T,
) -> Unit {
  m_surface_holder__unlock_canvas_and_post.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceHolder::cast(
  obj : T,
) -> SurfaceHolder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.SurfaceHolder`.
pub fn SurfaceHolder::implement(
  add_callback? : (SurfaceHolder_Callback?) -> Unit raise?,
  remove_callback? : (SurfaceHolder_Callback?) -> Unit raise?,
  is_creating? : () -> Bool raise?,
  set_type? : (Int32) -> Unit raise?,
  set_fixed_size? : (Int32, Int32) -> Unit raise?,
  set_size_from_layout? : () -> Unit raise?,
  set_format? : (Int32) -> Unit raise?,
  set_keep_screen_on? : (Bool) -> Unit raise?,
  lock_canvas? : () -> @AndroidGraphics.Canvas? raise?,
  lock_canvas_rect? : (@AndroidGraphics.Rect?) -> @AndroidGraphics.Canvas? raise?,
  unlock_canvas_and_post? : (@AndroidGraphics.Canvas?) -> Unit raise?,
  surface_frame? : () -> @AndroidGraphics.Rect? raise?,
  surface? : () -> Surface? raise?,
) -> SurfaceHolder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/view/SurfaceHolder"], (
    __sig,
    __args,
  ) => {
    if __sig == "addCallback(Landroid/view/SurfaceHolder$Callback;)V" &&
      __args.length() >= 1 {
      match add_callback {
        None => None
        Some(__cb) => {
          let __a0 : SurfaceHolder_Callback? = match __args[0] {
            None => None
            Some(obj) => Some(SurfaceHolder_Callback::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "removeCallback(Landroid/view/SurfaceHolder$Callback;)V" &&
      __args.length() >= 1 {
      match remove_callback {
        None => None
        Some(__cb) => {
          let __a0 : SurfaceHolder_Callback? = match __args[0] {
            None => None
            Some(obj) => Some(SurfaceHolder_Callback::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "isCreating()Z" {
      match is_creating {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else if __sig == "setType(I)V" && __args.length() >= 1 {
      match set_type {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          __cb(__a0)
          None
        }
      }
    } else if __sig == "setFixedSize(II)V" && __args.length() >= 2 {
      match set_fixed_size {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 = @JniRuntime.unbox_int(__args[1])
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig == "setSizeFromLayout()V" {
      match set_size_from_layout {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "setFormat(I)V" && __args.length() >= 1 {
      match set_format {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          __cb(__a0)
          None
        }
      }
    } else if __sig == "setKeepScreenOn(Z)V" && __args.length() >= 1 {
      match set_keep_screen_on {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_bool(__args[0])
          __cb(__a0)
          None
        }
      }
    } else if __sig == "lockCanvas()Landroid/graphics/Canvas;" {
      match lock_canvas {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig ==
      "lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;" &&
      __args.length() >= 1 {
      match lock_canvas_rect {
        None => None
        Some(__cb) => {
          let __a0 : @AndroidGraphics.Rect? = match __args[0] {
            None => None
            Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
          }
          match __cb(__a0) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else if __sig == "unlockCanvasAndPost(Landroid/graphics/Canvas;)V" &&
      __args.length() >= 1 {
      match unlock_canvas_and_post {
        None => None
        Some(__cb) => {
          let __a0 : @AndroidGraphics.Canvas? = match __args[0] {
            None => None
            Some(obj) => Some(@AndroidGraphics.Canvas::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "getSurfaceFrame()Landroid/graphics/Rect;" {
      match surface_frame {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig == "getSurface()Landroid/view/Surface;" {
      match surface {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else {
      None
    }
  })
  SurfaceHolder::from_jobject(__proxy)
}
