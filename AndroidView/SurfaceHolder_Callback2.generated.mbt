///|
/// Additional callbacks that can be received for `Callback`.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback2>
/// java: android.view.SurfaceHolder$Callback2
pub struct SurfaceHolder_Callback2(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceHolder_Callback2 with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceHolder_Callback2 with fn from_jobject(
  obj,
) {
  SurfaceHolder_Callback2(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceHolder_Callback2 with fn static_class_name() {
  Some(b"android/view/SurfaceHolder$Callback2")
}

///|
pub impl Eq for SurfaceHolder_Callback2 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceHolder_Callback2 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceHolder_Callback2 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceHolder_Callback2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceHolder_Callback2 with Eq::{equal, not_equal}

///|
pub extend SurfaceHolder_Callback2 with Hash::{hash_combine, hash}

///|
pub extend SurfaceHolder_Callback2 with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceHolder_Callback2 with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SurfaceHolder_Callback2",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceHolder_Callback2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceHolder_Callback2 {
  fn as_surface_holder_callback2(Self) -> SurfaceHolder_Callback2
}

///|
pub impl IsSurfaceHolder_Callback2 for SurfaceHolder_Callback2 with fn as_surface_holder_callback2(
  self,
) {
  self
}

///|
pub extend SurfaceHolder_Callback2 with IsSurfaceHolder_Callback2::{
  as_surface_holder_callback2,
}

///|
pub impl IsSurfaceHolder_Callback for SurfaceHolder_Callback2 with fn as_surface_holder_callback(
  self,
) {
  SurfaceHolder_Callback::from_jobject(self.0)
}

///|
pub extend SurfaceHolder_Callback2 with IsSurfaceHolder_Callback::{
  as_surface_holder_callback,
}

///|
pub impl @JavaLang.IsObject for SurfaceHolder_Callback2 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceHolder_Callback2 with @JavaLang.IsObject::{as_object}

///|
let m_surface_holder_callback2__surface_redraw_needed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder$Callback2", b"surfaceRedrawNeeded", b"(Landroid/view/SurfaceHolder;)V",
  false,
)

///|
/// Called when the application needs to redraw the content of its surface, after it is resized or for some other reason.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback2#surfaceRedrawNeeded(android.view.SurfaceHolder)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback2::surface_redraw_needed(
  self : SurfaceHolder_Callback2,
  holder : T,
) -> Unit {
  m_surface_holder_callback2__surface_redraw_needed.invoke_void_obj(
    self.0,
    holder.as_surface_holder().as_jobject(),
  )
}

///|
let m_surface_holder_callback2__surface_redraw_needed_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder$Callback2", b"surfaceRedrawNeededAsync", b"(Landroid/view/SurfaceHolder;Ljava/lang/Runnable;)V",
  false,
)

///|
/// An alternative to surfaceRedrawNeeded where it is not required to block until the redraw is complete.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback2#surfaceRedrawNeededAsync(android.view.SurfaceHolder,%20java.lang.Runnable)>
pub fn[T0 : IsSurfaceHolder, T1 : @JavaLang.IsRunnable] SurfaceHolder_Callback2::surface_redraw_needed_async(
  self : SurfaceHolder_Callback2,
  holder : T0,
  drawing_finished : T1,
) -> Unit {
  m_surface_holder_callback2__surface_redraw_needed_async.invoke_void_obj_obj(
    self.0,
    holder.as_surface_holder().as_jobject(),
    drawing_finished.as_runnable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceHolder_Callback2::cast(
  obj : T,
) -> SurfaceHolder_Callback2? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// This is called immediately after the surface is first created.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback#surfaceCreated(android.view.SurfaceHolder)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback2::surface_created(
  self : SurfaceHolder_Callback2,
  holder : T,
) -> Unit {
  self.as_surface_holder_callback().surface_created(holder)
}

///|
/// This is called immediately after any structural changes (format or size) have been made to the surface.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback#surfaceChanged(android.view.SurfaceHolder,%20int,%20int,%20int)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback2::surface_changed(
  self : SurfaceHolder_Callback2,
  holder : T,
  format : Int32,
  width : Int32,
  height : Int32,
) -> Unit {
  self
  .as_surface_holder_callback()
  .surface_changed(holder, format, width, height)
}

///|
/// This is called immediately before a surface is being destroyed.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.Callback#surfaceDestroyed(android.view.SurfaceHolder)>
pub fn[T : IsSurfaceHolder] SurfaceHolder_Callback2::surface_destroyed(
  self : SurfaceHolder_Callback2,
  holder : T,
) -> Unit {
  self.as_surface_holder_callback().surface_destroyed(holder)
}

///|
/// Proxy implementing `android.view.SurfaceHolder$Callback2`.
pub fn SurfaceHolder_Callback2::implement(
  surface_redraw_needed? : (SurfaceHolder) -> Unit raise?,
  surface_created? : (SurfaceHolder) -> Unit raise?,
  surface_changed? : (SurfaceHolder, Int32, Int32, Int32) -> Unit raise?,
  surface_destroyed? : (SurfaceHolder) -> Unit raise?,
) -> SurfaceHolder_Callback2 raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/SurfaceHolder$Callback2"],
    (__sig, __args) => {
      if __sig == "surfaceRedrawNeeded(Landroid/view/SurfaceHolder;)V" &&
        __args.length() >= 1 {
        match surface_redraw_needed {
          None => None
          Some(__cb) => {
            let __a0 : SurfaceHolder = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                SurfaceHolder::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => SurfaceHolder::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "surfaceCreated(Landroid/view/SurfaceHolder;)V" &&
        __args.length() >= 1 {
        match surface_created {
          None => None
          Some(__cb) => {
            let __a0 : SurfaceHolder = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                SurfaceHolder::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => SurfaceHolder::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "surfaceChanged(Landroid/view/SurfaceHolder;III)V" &&
        __args.length() >= 4 {
        match surface_changed {
          None => None
          Some(__cb) => {
            let __a0 : SurfaceHolder = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                SurfaceHolder::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => SurfaceHolder::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 = @JniRuntime.unbox_int(__args[3])
            __cb(__a0, __a1, __a2, __a3)
            None
          }
        }
      } else if __sig == "surfaceDestroyed(Landroid/view/SurfaceHolder;)V" &&
        __args.length() >= 1 {
        match surface_destroyed {
          None => None
          Some(__cb) => {
            let __a0 : SurfaceHolder = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                SurfaceHolder::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => SurfaceHolder::from_jobject(obj)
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
  SurfaceHolder_Callback2::from_jobject(__proxy)
}
