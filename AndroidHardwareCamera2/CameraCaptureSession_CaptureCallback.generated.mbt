///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.CaptureCallback>
/// java: android.hardware.camera2.CameraCaptureSession$CaptureCallback
pub struct CameraCaptureSession_CaptureCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraCaptureSession_CaptureCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraCaptureSession_CaptureCallback with fn from_jobject(
  obj,
) {
  CameraCaptureSession_CaptureCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraCaptureSession_CaptureCallback with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraCaptureSession$CaptureCallback")
}

///|
pub impl Eq for CameraCaptureSession_CaptureCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraCaptureSession_CaptureCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraCaptureSession_CaptureCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraCaptureSession_CaptureCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraCaptureSession_CaptureCallback with Eq::{equal, not_equal}

///|
pub extend CameraCaptureSession_CaptureCallback with Hash::{hash_combine, hash}

///|
pub extend CameraCaptureSession_CaptureCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraCaptureSession_CaptureCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CameraCaptureSession_CaptureCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraCaptureSession_CaptureCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraCaptureSession_CaptureCallback {
  fn as_camera_capture_session_capture_callback(Self) -> CameraCaptureSession_CaptureCallback
}

///|
pub impl IsCameraCaptureSession_CaptureCallback for CameraCaptureSession_CaptureCallback with fn as_camera_capture_session_capture_callback(
  self,
) {
  self
}

///|
pub extend CameraCaptureSession_CaptureCallback with IsCameraCaptureSession_CaptureCallback::{
  as_camera_capture_session_capture_callback,
}

///|
pub impl @JavaLang.IsObject for CameraCaptureSession_CaptureCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraCaptureSession_CaptureCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_camera_capture_session_capture_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.CaptureCallback#CaptureCallback()>
pub fn CameraCaptureSession_CaptureCallback::new() -> CameraCaptureSession_CaptureCallback {
  let made = m_camera_capture_session_capture_callback__new.invoke_new_0()
  match made {
    Some(obj) => CameraCaptureSession_CaptureCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraCaptureSession_CaptureCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_camera_capture_session_capture_callback__on_capture_buffer_lost : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"onCaptureBufferLost",
  b"(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/view/Surface;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.CaptureCallback#onCaptureBufferLost(android.hardware.camera2.CameraCaptureSession,%20android.hardware.camera2.CaptureRequest,%20android.view.Surface,%20long)>
pub fn[
  T0 : IsCameraCaptureSession,
  T1 : IsCaptureRequest,
  T2 : @AndroidView.IsSurface,
] CameraCaptureSession_CaptureCallback::on_capture_buffer_lost(
  self : CameraCaptureSession_CaptureCallback,
  session : T0,
  request : T1,
  target : T2,
  frame_number : Int64,
) -> Unit {
  let args = m_camera_capture_session_capture_callback__on_capture_buffer_lost.borrow_args(
    4,
  )
  let held0 = session.as_camera_capture_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_capture_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = target.as_surface().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, frame_number)
  m_camera_capture_session_capture_callback__on_capture_buffer_lost.invoke_void(
    self.0,
    args,
  )
  m_camera_capture_session_capture_callback__on_capture_buffer_lost.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_camera_capture_session_capture_callback__on_capture_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"onCaptureCompleted",
  b"(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.CaptureCallback#onCaptureCompleted(android.hardware.camera2.CameraCaptureSession,%20android.hardware.camera2.CaptureRequest,%20android.hardware.camera2.TotalCaptureResult)>
pub fn[
  T0 : IsCameraCaptureSession,
  T1 : IsCaptureRequest,
  T2 : IsTotalCaptureResult,
] CameraCaptureSession_CaptureCallback::on_capture_completed(
  self : CameraCaptureSession_CaptureCallback,
  session : T0,
  request : T1,
  result : T2,
) -> Unit {
  let args = m_camera_capture_session_capture_callback__on_capture_completed.borrow_args(
    3,
  )
  let held0 = session.as_camera_capture_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_capture_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = result.as_total_capture_result().as_jobject()
  args.set_obj(2, held2)
  m_camera_capture_session_capture_callback__on_capture_completed.invoke_void(
    self.0,
    args,
  )
  m_camera_capture_session_capture_callback__on_capture_completed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_camera_capture_session_capture_callback__on_capture_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"onCaptureFailed",
  b"(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.CaptureCallback#onCaptureFailed(android.hardware.camera2.CameraCaptureSession,%20android.hardware.camera2.CaptureRequest,%20android.hardware.camera2.CaptureFailure)>
pub fn[
  T0 : IsCameraCaptureSession,
  T1 : IsCaptureRequest,
  T2 : IsCaptureFailure,
] CameraCaptureSession_CaptureCallback::on_capture_failed(
  self : CameraCaptureSession_CaptureCallback,
  session : T0,
  request : T1,
  failure : T2,
) -> Unit {
  let args = m_camera_capture_session_capture_callback__on_capture_failed.borrow_args(
    3,
  )
  let held0 = session.as_camera_capture_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_capture_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = failure.as_capture_failure().as_jobject()
  args.set_obj(2, held2)
  m_camera_capture_session_capture_callback__on_capture_failed.invoke_void(
    self.0,
    args,
  )
  m_camera_capture_session_capture_callback__on_capture_failed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_camera_capture_session_capture_callback__on_capture_progressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"onCaptureProgressed",
  b"(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureResult;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.CaptureCallback#onCaptureProgressed(android.hardware.camera2.CameraCaptureSession,%20android.hardware.camera2.CaptureRequest,%20android.hardware.camera2.CaptureResult)>
pub fn[T0 : IsCameraCaptureSession, T1 : IsCaptureRequest, T2 : IsCaptureResult] CameraCaptureSession_CaptureCallback::on_capture_progressed(
  self : CameraCaptureSession_CaptureCallback,
  session : T0,
  request : T1,
  partial_result : T2,
) -> Unit {
  let args = m_camera_capture_session_capture_callback__on_capture_progressed.borrow_args(
    3,
  )
  let held0 = session.as_camera_capture_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_capture_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = partial_result.as_capture_result().as_jobject()
  args.set_obj(2, held2)
  m_camera_capture_session_capture_callback__on_capture_progressed.invoke_void(
    self.0,
    args,
  )
  m_camera_capture_session_capture_callback__on_capture_progressed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_camera_capture_session_capture_callback__on_capture_sequence_aborted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"onCaptureSequenceAborted",
  b"(Landroid/hardware/camera2/CameraCaptureSession;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.CaptureCallback#onCaptureSequenceAborted(android.hardware.camera2.CameraCaptureSession,%20int)>
pub fn[T : IsCameraCaptureSession] CameraCaptureSession_CaptureCallback::on_capture_sequence_aborted(
  self : CameraCaptureSession_CaptureCallback,
  session : T,
  sequence_id : Int32,
) -> Unit {
  m_camera_capture_session_capture_callback__on_capture_sequence_aborted.invoke_void_obj_i32(
    self.0,
    session.as_camera_capture_session().as_jobject(),
    sequence_id,
  )
}

///|
let m_camera_capture_session_capture_callback__on_capture_sequence_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"onCaptureSequenceCompleted",
  b"(Landroid/hardware/camera2/CameraCaptureSession;IJ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.CaptureCallback#onCaptureSequenceCompleted(android.hardware.camera2.CameraCaptureSession,%20int,%20long)>
pub fn[T : IsCameraCaptureSession] CameraCaptureSession_CaptureCallback::on_capture_sequence_completed(
  self : CameraCaptureSession_CaptureCallback,
  session : T,
  sequence_id : Int32,
  frame_number : Int64,
) -> Unit {
  let args = m_camera_capture_session_capture_callback__on_capture_sequence_completed.borrow_args(
    3,
  )
  let held0 = session.as_camera_capture_session().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, sequence_id)
  args.set_i64(2, frame_number)
  m_camera_capture_session_capture_callback__on_capture_sequence_completed.invoke_void(
    self.0,
    args,
  )
  m_camera_capture_session_capture_callback__on_capture_sequence_completed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_camera_capture_session_capture_callback__on_capture_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"onCaptureStarted",
  b"(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.CaptureCallback#onCaptureStarted(android.hardware.camera2.CameraCaptureSession,%20android.hardware.camera2.CaptureRequest,%20long,%20long)>
pub fn[T0 : IsCameraCaptureSession, T1 : IsCaptureRequest] CameraCaptureSession_CaptureCallback::on_capture_started(
  self : CameraCaptureSession_CaptureCallback,
  session : T0,
  request : T1,
  timestamp : Int64,
  frame_number : Int64,
) -> Unit {
  let args = m_camera_capture_session_capture_callback__on_capture_started.borrow_args(
    4,
  )
  let held0 = session.as_camera_capture_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_capture_request().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, timestamp)
  args.set_i64(3, frame_number)
  m_camera_capture_session_capture_callback__on_capture_started.invoke_void(
    self.0,
    args,
  )
  m_camera_capture_session_capture_callback__on_capture_started.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_camera_capture_session_capture_callback__on_readout_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"onReadoutStarted",
  b"(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCaptureSession.CaptureCallback#onReadoutStarted(android.hardware.camera2.CameraCaptureSession,%20android.hardware.camera2.CaptureRequest,%20long,%20long)>
pub fn[T0 : IsCameraCaptureSession, T1 : IsCaptureRequest] CameraCaptureSession_CaptureCallback::on_readout_started(
  self : CameraCaptureSession_CaptureCallback,
  session : T0,
  request : T1,
  timestamp : Int64,
  frame_number : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_camera_capture_session_capture_callback__on_readout_started.borrow_args(
    4,
  )
  let held0 = session.as_camera_capture_session().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_capture_request().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, timestamp)
  args.set_i64(3, frame_number)
  m_camera_capture_session_capture_callback__on_readout_started.invoke_void(
    self.0,
    args,
  )
  m_camera_capture_session_capture_callback__on_readout_started.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn CameraCaptureSession_CaptureCallback::on_readout_started_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraCaptureSession_CaptureCallback::cast(
  obj : T,
) -> CameraCaptureSession_CaptureCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.android.hardware.camera2.CameraCaptureSession$CaptureCallback`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait CameraCaptureSession_CaptureCallbackImpl {
  fn on_capture_completed(
    Self,
    CameraCaptureSession_CaptureCallback,
    CameraCaptureSession,
    CaptureRequest,
    TotalCaptureResult,
  ) -> Unit raise = _
  fn on_capture_failed(
    Self,
    CameraCaptureSession_CaptureCallback,
    CameraCaptureSession,
    CaptureRequest,
    CaptureFailure,
  ) -> Unit raise = _
}

///|
let m_camera_capture_session_capture_callback_super_on_capture_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"onCaptureCompleted",
  b"(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V",
  false,
)

///|
/// Calls `super.onCaptureCompleted` non-virtually on `android.hardware.camera2.CameraCaptureSession$CaptureCallback`.
pub fn CameraCaptureSession_CaptureCallback::super_on_capture_completed(
  self : CameraCaptureSession_CaptureCallback,
  a0 : CameraCaptureSession,
  a1 : CaptureRequest,
  a2 : TotalCaptureResult,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"android/hardware/camera2/CameraCaptureSession$CaptureCallback",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_camera_capture_session_capture_callback_super_on_capture_completed.borrow_args(
    3,
  )
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  let held1 = a1.as_jobject()
  args.set_obj(1, held1)
  let held2 = a2.as_jobject()
  args.set_obj(2, held2)
  m_camera_capture_session_capture_callback_super_on_capture_completed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_camera_capture_session_capture_callback_super_on_capture_completed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_camera_capture_session_capture_callback_super_on_capture_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"onCaptureFailed",
  b"(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V",
  false,
)

///|
/// Calls `super.onCaptureFailed` non-virtually on `android.hardware.camera2.CameraCaptureSession$CaptureCallback`.
pub fn CameraCaptureSession_CaptureCallback::super_on_capture_failed(
  self : CameraCaptureSession_CaptureCallback,
  a0 : CameraCaptureSession,
  a1 : CaptureRequest,
  a2 : CaptureFailure,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(
      b"android/hardware/camera2/CameraCaptureSession$CaptureCallback",
    ) {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_camera_capture_session_capture_callback_super_on_capture_failed.borrow_args(
    3,
  )
  let held0 = a0.as_jobject()
  args.set_obj(0, held0)
  let held1 = a1.as_jobject()
  args.set_obj(1, held1)
  let held2 = a2.as_jobject()
  args.set_obj(2, held2)
  m_camera_capture_session_capture_callback_super_on_capture_failed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_camera_capture_session_capture_callback_super_on_capture_failed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.onCaptureCompleted`.
impl CameraCaptureSession_CaptureCallbackImpl with fn on_capture_completed(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
) {
  ()
}

///|
/// Java already ran `super.onCaptureFailed`.
impl CameraCaptureSession_CaptureCallbackImpl with fn on_capture_failed(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
) {
  ()
}

///|
fn dispatch_camera_capture_session_capture_callback_impl(
  target : &CameraCaptureSession_CaptureCallbackImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : CameraCaptureSession_CaptureCallback = CameraCaptureSession_CaptureCallback::from_jobject(
    obj,
  )
  match key {
    "on_capture_completed" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          CameraCaptureSession::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraCaptureSession::from_jobject(obj)
      }
      let a1 = match args[2] {
        None => {
          @JniRuntime.abort_null()
          CaptureRequest::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CaptureRequest::from_jobject(obj)
      }
      let a2 = match args[3] {
        None => {
          @JniRuntime.abort_null()
          TotalCaptureResult::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => TotalCaptureResult::from_jobject(obj)
      }
      target.on_capture_completed(host, a0, a1, a2)
      None
    }
    "on_capture_failed" => {
      let a0 = match args[1] {
        None => {
          @JniRuntime.abort_null()
          CameraCaptureSession::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CameraCaptureSession::from_jobject(obj)
      }
      let a1 = match args[2] {
        None => {
          @JniRuntime.abort_null()
          CaptureRequest::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CaptureRequest::from_jobject(obj)
      }
      let a2 = match args[3] {
        None => {
          @JniRuntime.abort_null()
          CaptureFailure::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => CaptureFailure::from_jobject(obj)
      }
      target.on_capture_failed(host, a0, a1, a2)
      None
    }
    _ => None
  }
}

///|
let m_camera_capture_session_capture_callback_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/hardware/camera2/CameraCaptureSession$CaptureCallback", b"<init>",
  b"(J)V", false,
)

///|
/// A new `mbt.sub.android.hardware.camera2.CameraCaptureSession$CaptureCallback` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn CameraCaptureSession_CaptureCallback::from_impl(
  target : &CameraCaptureSession_CaptureCallbackImpl,
) -> CameraCaptureSession_CaptureCallback raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override((obj, key, args) => {
    dispatch_camera_capture_session_capture_callback_impl(
      target, obj, key, args,
    )
  })
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_camera_capture_session_capture_callback_impl_new.invoke_new(args)
  match made {
    Some(obj) => CameraCaptureSession_CaptureCallback::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.hardware.camera2.CameraCaptureSession$CaptureCallback` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `CameraCaptureSession_CaptureCallback::replace_impl_factory` to swap it.
pub fn CameraCaptureSession_CaptureCallback::register_impl_factory(
  make : (CameraCaptureSession_CaptureCallback) -> &CameraCaptureSession_CaptureCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/android/hardware/camera2/CameraCaptureSession$CaptureCallback",
    obj => {
      let target = make(CameraCaptureSession_CaptureCallback::from_jobject(obj))
      @JniRuntime.pin_override((stub, key, args) => {
        dispatch_camera_capture_session_capture_callback_impl(
          target, stub, key, args,
        )
      })
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.android.hardware.camera2.CameraCaptureSession$CaptureCallback`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn CameraCaptureSession_CaptureCallback::replace_impl_factory(
  make : (CameraCaptureSession_CaptureCallback) -> &CameraCaptureSession_CaptureCallbackImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory(
    "mbt/sub/android/hardware/camera2/CameraCaptureSession$CaptureCallback",
    obj => {
      let target = make(CameraCaptureSession_CaptureCallback::from_jobject(obj))
      @JniRuntime.pin_override((stub, key, args) => {
        dispatch_camera_capture_session_capture_callback_impl(
          target, stub, key, args,
        )
      })
    },
  )
}

///|
/// `mbt.sub.android.hardware.camera2.CameraCaptureSession$CaptureCallback`, for `Class` arguments and manifests.
pub fn CameraCaptureSession_CaptureCallback::impl_class_name() -> String {
  "mbt.sub.android.hardware.camera2.CameraCaptureSession$CaptureCallback"
}
