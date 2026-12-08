///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.StateCallback>
/// java: android.hardware.camera2.CameraCaptureSession$StateCallback
pub struct CameraCaptureSession_StateCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraCaptureSession_StateCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraCaptureSession_StateCallback with fn from_jobject(
  obj,
) {
  CameraCaptureSession_StateCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraCaptureSession_StateCallback with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraCaptureSession$StateCallback")
}

///|
pub impl Eq for CameraCaptureSession_StateCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraCaptureSession_StateCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraCaptureSession_StateCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraCaptureSession_StateCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraCaptureSession_StateCallback with Eq::{equal, not_equal}

///|
pub extend CameraCaptureSession_StateCallback with Hash::{hash_combine, hash}

///|
pub extend CameraCaptureSession_StateCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraCaptureSession_StateCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CameraCaptureSession_StateCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraCaptureSession_StateCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraCaptureSession_StateCallback {
  fn as_camera_capture_session_state_callback(Self) -> CameraCaptureSession_StateCallback
}

///|
pub impl IsCameraCaptureSession_StateCallback for CameraCaptureSession_StateCallback with fn as_camera_capture_session_state_callback(
  self,
) {
  self
}

///|
pub extend CameraCaptureSession_StateCallback with IsCameraCaptureSession_StateCallback::{
  as_camera_capture_session_state_callback,
}

///|
pub impl @JavaLang.IsObject for CameraCaptureSession_StateCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraCaptureSession_StateCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_camera_capture_session_state_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$StateCallback", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.StateCallback#StateCallback()>
pub fn CameraCaptureSession_StateCallback::new() -> CameraCaptureSession_StateCallback {
  let made = m_camera_capture_session_state_callback__new.invoke_new_0()
  match made {
    Some(obj) => CameraCaptureSession_StateCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraCaptureSession_StateCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_camera_capture_session_state_callback__on_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$StateCallback", b"onActive", b"(Landroid/hardware/camera2/CameraCaptureSession;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.StateCallback#onActive(android.hardware.camera2.CameraCaptureSession)>
pub fn[T : IsCameraCaptureSession] CameraCaptureSession_StateCallback::on_active(
  self : CameraCaptureSession_StateCallback,
  session : T,
) -> Unit {
  m_camera_capture_session_state_callback__on_active.invoke_void_obj(
    self.0,
    session.as_camera_capture_session().as_jobject(),
  )
}

///|
let m_camera_capture_session_state_callback__on_capture_queue_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$StateCallback", b"onCaptureQueueEmpty",
  b"(Landroid/hardware/camera2/CameraCaptureSession;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.StateCallback#onCaptureQueueEmpty(android.hardware.camera2.CameraCaptureSession)>
pub fn[T : IsCameraCaptureSession] CameraCaptureSession_StateCallback::on_capture_queue_empty(
  self : CameraCaptureSession_StateCallback,
  session : T,
) -> Unit {
  m_camera_capture_session_state_callback__on_capture_queue_empty.invoke_void_obj(
    self.0,
    session.as_camera_capture_session().as_jobject(),
  )
}

///|
let m_camera_capture_session_state_callback__on_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$StateCallback", b"onClosed", b"(Landroid/hardware/camera2/CameraCaptureSession;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.StateCallback#onClosed(android.hardware.camera2.CameraCaptureSession)>
pub fn[T : IsCameraCaptureSession] CameraCaptureSession_StateCallback::on_closed(
  self : CameraCaptureSession_StateCallback,
  session : T,
) -> Unit {
  m_camera_capture_session_state_callback__on_closed.invoke_void_obj(
    self.0,
    session.as_camera_capture_session().as_jobject(),
  )
}

///|
let m_camera_capture_session_state_callback__on_configure_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$StateCallback", b"onConfigureFailed",
  b"(Landroid/hardware/camera2/CameraCaptureSession;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.StateCallback#onConfigureFailed(android.hardware.camera2.CameraCaptureSession)>
pub fn[T : IsCameraCaptureSession] CameraCaptureSession_StateCallback::on_configure_failed(
  self : CameraCaptureSession_StateCallback,
  arg0 : T,
) -> Unit {
  m_camera_capture_session_state_callback__on_configure_failed.invoke_void_obj(
    self.0,
    arg0.as_camera_capture_session().as_jobject(),
  )
}

///|
let m_camera_capture_session_state_callback__on_configured : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$StateCallback", b"onConfigured",
  b"(Landroid/hardware/camera2/CameraCaptureSession;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.StateCallback#onConfigured(android.hardware.camera2.CameraCaptureSession)>
pub fn[T : IsCameraCaptureSession] CameraCaptureSession_StateCallback::on_configured(
  self : CameraCaptureSession_StateCallback,
  arg0 : T,
) -> Unit {
  m_camera_capture_session_state_callback__on_configured.invoke_void_obj(
    self.0,
    arg0.as_camera_capture_session().as_jobject(),
  )
}

///|
let m_camera_capture_session_state_callback__on_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$StateCallback", b"onReady", b"(Landroid/hardware/camera2/CameraCaptureSession;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.StateCallback#onReady(android.hardware.camera2.CameraCaptureSession)>
pub fn[T : IsCameraCaptureSession] CameraCaptureSession_StateCallback::on_ready(
  self : CameraCaptureSession_StateCallback,
  session : T,
) -> Unit {
  m_camera_capture_session_state_callback__on_ready.invoke_void_obj(
    self.0,
    session.as_camera_capture_session().as_jobject(),
  )
}

///|
let m_camera_capture_session_state_callback__on_surface_prepared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$StateCallback", b"onSurfacePrepared",
  b"(Landroid/hardware/camera2/CameraCaptureSession;Landroid/view/Surface;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.StateCallback#onSurfacePrepared(android.hardware.camera2.CameraCaptureSession,%20android.view.Surface)>
pub fn[T0 : IsCameraCaptureSession, T1 : @AndroidView.IsSurface] CameraCaptureSession_StateCallback::on_surface_prepared(
  self : CameraCaptureSession_StateCallback,
  session : T0,
  surface : T1,
) -> Unit {
  m_camera_capture_session_state_callback__on_surface_prepared.invoke_void_obj_obj(
    self.0,
    session.as_camera_capture_session().as_jobject(),
    surface.as_surface().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraCaptureSession_StateCallback::cast(
  obj : T,
) -> CameraCaptureSession_StateCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.android.hardware.camera2.CameraCaptureSession$StateCallback`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait CameraCaptureSession_StateCallbackImpl {
  fn on_configured(
    Self,
    CameraCaptureSession_StateCallback,
    CameraCaptureSession,
  ) -> Unit raise
  fn on_configure_failed(
    Self,
    CameraCaptureSession_StateCallback,
    CameraCaptureSession,
  ) -> Unit raise
}

///|
fn dispatch_camera_capture_session_state_callback_impl(
  target : &CameraCaptureSession_StateCallbackImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : CameraCaptureSession_StateCallback = CameraCaptureSession_StateCallback::from_jobject(
    obj,
  )
  match key {
    "on_configured" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          CameraCaptureSession::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraCaptureSession::from_jobject(obj)
      }
      target.on_configured(host, a0)
      None
    }
    "on_configure_failed" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          CameraCaptureSession::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraCaptureSession::from_jobject(obj)
      }
      target.on_configure_failed(host, a0)
      None
    }
    _ => None
  }
}

///|
fn dispatch_camera_capture_session_state_callback_impl_fast(
  target : &CameraCaptureSession_StateCallbackImpl,
  obj : @JniRuntime.JObject,
  key : String,
  obj0 : @JniRuntime.JObject?,
  a0 : Int32,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
  a4 : Int32,
) -> Int32 raise {
  ignore(obj0)
  ignore(a0)
  ignore(a1)
  ignore(a2)
  ignore(a3)
  ignore(a4)
  let host : CameraCaptureSession_StateCallback = CameraCaptureSession_StateCallback::from_jobject(
    obj,
  )
  match key {
    "on_configured" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          CameraCaptureSession::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraCaptureSession::from_jobject(obj)
      }
      target.on_configured(host, arg0)
      0
    }
    "on_configure_failed" => {
      let arg0 = match obj0 {
        None => {
          @JniRuntime.abort_null()
          CameraCaptureSession::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraCaptureSession::from_jobject(obj)
      }
      target.on_configure_failed(host, arg0)
      0
    }
    _ => 0
  }
}

///|
let m_camera_capture_session_state_callback_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/hardware/camera2/CameraCaptureSession$StateCallback", b"<init>",
  b"(J)V", false,
)

///|
/// A new `mbt.sub.android.hardware.camera2.CameraCaptureSession$StateCallback` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn CameraCaptureSession_StateCallback::from_impl(
  target : &CameraCaptureSession_StateCallbackImpl,
) -> CameraCaptureSession_StateCallback raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => {
      dispatch_camera_capture_session_state_callback_impl(
        target, obj, key, args,
      )
    },
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_camera_capture_session_state_callback_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_camera_capture_session_state_callback_impl_new.invoke_new(args)
  match made {
    Some(obj) => CameraCaptureSession_StateCallback::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.hardware.camera2.CameraCaptureSession$StateCallback` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `CameraCaptureSession_StateCallback::replace_impl_factory` to swap it.
pub fn CameraCaptureSession_StateCallback::register_impl_factory(
  make : (CameraCaptureSession_StateCallback) -> &CameraCaptureSession_StateCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/android/hardware/camera2/CameraCaptureSession$StateCallback",
    obj => {
      let target = make(CameraCaptureSession_StateCallback::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_camera_capture_session_state_callback_impl(
            target, stub, key, args,
          )
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_camera_capture_session_state_callback_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.android.hardware.camera2.CameraCaptureSession$StateCallback`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn CameraCaptureSession_StateCallback::replace_impl_factory(
  make : (CameraCaptureSession_StateCallback) -> &CameraCaptureSession_StateCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/android/hardware/camera2/CameraCaptureSession$StateCallback",
    obj => {
      let target = make(CameraCaptureSession_StateCallback::from_jobject(obj))
      @JniRuntime.pin_override_fast(
        (stub, key, args) => {
          dispatch_camera_capture_session_state_callback_impl(
            target, stub, key, args,
          )
        },
        (stub, key, obj0, a0, a1, a2, a3, a4) => {
          dispatch_camera_capture_session_state_callback_impl_fast(
            target, stub, key, obj0, a0, a1, a2, a3, a4,
          )
        },
      )
    },
  )
}

///|
/// `mbt.sub.android.hardware.camera2.CameraCaptureSession$StateCallback`, for `Class` arguments and manifests.
pub fn CameraCaptureSession_StateCallback::impl_class_name() -> String {
  "mbt.sub.android.hardware.camera2.CameraCaptureSession$StateCallback"
}
