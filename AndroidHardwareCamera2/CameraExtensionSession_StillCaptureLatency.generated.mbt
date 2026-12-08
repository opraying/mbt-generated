///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StillCaptureLatency>
/// java: android.hardware.camera2.CameraExtensionSession$StillCaptureLatency
pub struct CameraExtensionSession_StillCaptureLatency(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession_StillCaptureLatency with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession_StillCaptureLatency with fn from_jobject(
  obj,
) {
  CameraExtensionSession_StillCaptureLatency(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraExtensionSession_StillCaptureLatency with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraExtensionSession$StillCaptureLatency")
}

///|
pub impl Eq for CameraExtensionSession_StillCaptureLatency with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CameraExtensionSession_StillCaptureLatency with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraExtensionSession_StillCaptureLatency with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraExtensionSession_StillCaptureLatency with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraExtensionSession_StillCaptureLatency with Eq::{
  equal,
  not_equal,
}

///|
pub extend CameraExtensionSession_StillCaptureLatency with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CameraExtensionSession_StillCaptureLatency with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CameraExtensionSession_StillCaptureLatency with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CameraExtensionSession_StillCaptureLatency",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraExtensionSession_StillCaptureLatency with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCameraExtensionSession_StillCaptureLatency {
  fn as_camera_extension_session_still_capture_latency(Self) -> CameraExtensionSession_StillCaptureLatency
}

///|
pub impl IsCameraExtensionSession_StillCaptureLatency for CameraExtensionSession_StillCaptureLatency with fn as_camera_extension_session_still_capture_latency(
  self,
) {
  self
}

///|
pub extend CameraExtensionSession_StillCaptureLatency with IsCameraExtensionSession_StillCaptureLatency::{
  as_camera_extension_session_still_capture_latency,
}

///|
pub impl @JavaLang.IsObject for CameraExtensionSession_StillCaptureLatency with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraExtensionSession_StillCaptureLatency with @JavaLang.IsObject::{
  as_object,
}

///|
let m_camera_extension_session_still_capture_latency__capture_latency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$StillCaptureLatency", b"getCaptureLatency",
  b"()J", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StillCaptureLatency#getCaptureLatency()>
pub fn CameraExtensionSession_StillCaptureLatency::capture_latency(
  self : CameraExtensionSession_StillCaptureLatency,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_camera_extension_session_still_capture_latency__capture_latency.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn CameraExtensionSession_StillCaptureLatency::capture_latency_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_camera_extension_session_still_capture_latency__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$StillCaptureLatency", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StillCaptureLatency#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CameraExtensionSession_StillCaptureLatency::equals(
  self : CameraExtensionSession_StillCaptureLatency,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_camera_extension_session_still_capture_latency__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn CameraExtensionSession_StillCaptureLatency::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_camera_extension_session_still_capture_latency__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$StillCaptureLatency", b"hashCode",
  b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StillCaptureLatency#hashCode()>
pub fn CameraExtensionSession_StillCaptureLatency::hash_code(
  self : CameraExtensionSession_StillCaptureLatency,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_camera_extension_session_still_capture_latency__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn CameraExtensionSession_StillCaptureLatency::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_camera_extension_session_still_capture_latency__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$StillCaptureLatency", b"<init>",
  b"(JJ)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StillCaptureLatency#StillCaptureLatency(long,%20long)>
pub fn CameraExtensionSession_StillCaptureLatency::new(
  capture_latency : Int64,
  processing_latency : Int64,
) -> CameraExtensionSession_StillCaptureLatency raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_camera_extension_session_still_capture_latency__new.borrow_args(
    2,
  )
  args.set_i64(0, capture_latency)
  args.set_i64(1, processing_latency)
  let made = m_camera_extension_session_still_capture_latency__new.invoke_new(
    args,
  )
  m_camera_extension_session_still_capture_latency__new.release_args()
  match made {
    Some(obj) => CameraExtensionSession_StillCaptureLatency::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraExtensionSession_StillCaptureLatency::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn CameraExtensionSession_StillCaptureLatency::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_camera_extension_session_still_capture_latency__processing_latency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$StillCaptureLatency", b"getProcessingLatency",
  b"()J", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StillCaptureLatency#getProcessingLatency()>
pub fn CameraExtensionSession_StillCaptureLatency::processing_latency(
  self : CameraExtensionSession_StillCaptureLatency,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_camera_extension_session_still_capture_latency__processing_latency.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn CameraExtensionSession_StillCaptureLatency::processing_latency_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_camera_extension_session_still_capture_latency__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionSession$StillCaptureLatency", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionSession.StillCaptureLatency#toString()>
pub fn CameraExtensionSession_StillCaptureLatency::to_string_(
  self : CameraExtensionSession_StillCaptureLatency,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_camera_extension_session_still_capture_latency__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn CameraExtensionSession_StillCaptureLatency::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraExtensionSession_StillCaptureLatency::cast(
  obj : T,
) -> CameraExtensionSession_StillCaptureLatency? {
  @JniRuntime.cast(obj.as_jobject())
}
