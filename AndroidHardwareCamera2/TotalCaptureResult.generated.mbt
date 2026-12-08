///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/TotalCaptureResult>
/// java: android.hardware.camera2.TotalCaptureResult
pub struct TotalCaptureResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TotalCaptureResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TotalCaptureResult with fn from_jobject(obj) {
  TotalCaptureResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for TotalCaptureResult with fn static_class_name() {
  Some(b"android/hardware/camera2/TotalCaptureResult")
}

///|
pub impl Eq for TotalCaptureResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TotalCaptureResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TotalCaptureResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TotalCaptureResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TotalCaptureResult with Eq::{equal, not_equal}

///|
pub extend TotalCaptureResult with Hash::{hash_combine, hash}

///|
pub extend TotalCaptureResult with Show::{output, to_string}

///|
pub impl @debug.Debug for TotalCaptureResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TotalCaptureResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TotalCaptureResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsTotalCaptureResult {
  fn as_total_capture_result(Self) -> TotalCaptureResult
}

///|
pub impl IsTotalCaptureResult for TotalCaptureResult with fn as_total_capture_result(
  self,
) {
  self
}

///|
pub extend TotalCaptureResult with IsTotalCaptureResult::{
  as_total_capture_result,
}

///|
pub impl IsCameraMetadata for TotalCaptureResult with fn as_camera_metadata(
  self,
) {
  CameraMetadata::from_jobject(self.0)
}

///|
pub extend TotalCaptureResult with IsCameraMetadata::{as_camera_metadata}

///|
pub impl IsCaptureResult for TotalCaptureResult with fn as_capture_result(self) {
  CaptureResult::from_jobject(self.0)
}

///|
pub extend TotalCaptureResult with IsCaptureResult::{as_capture_result}

///|
pub impl @JavaLang.IsObject for TotalCaptureResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TotalCaptureResult with @JavaLang.IsObject::{as_object}

///|
let m_total_capture_result__partial_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/TotalCaptureResult", b"getPartialResults", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CaptureResult;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/TotalCaptureResult#getPartialResults()>
pub fn TotalCaptureResult::partial_results(
  self : TotalCaptureResult,
) -> @JavaUtil.List[CaptureResult] {
  let value = m_total_capture_result__partial_results.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_total_capture_result__physical_camera_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/TotalCaptureResult", b"getPhysicalCameraResults", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Landroid/hardware/camera2/CaptureResult;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/TotalCaptureResult#getPhysicalCameraResults()>
pub fn TotalCaptureResult::physical_camera_results(
  self : TotalCaptureResult,
) -> @JavaUtil.Map[@JavaLang.JString, CaptureResult]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_total_capture_result__physical_camera_results.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
pub fn TotalCaptureResult::physical_camera_results_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_total_capture_result__physical_camera_total_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/TotalCaptureResult", b"getPhysicalCameraTotalResults",
  b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Landroid/hardware/camera2/TotalCaptureResult;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/TotalCaptureResult#getPhysicalCameraTotalResults()>
pub fn TotalCaptureResult::physical_camera_total_results(
  self : TotalCaptureResult,
) -> @JavaUtil.Map[@JavaLang.JString, TotalCaptureResult] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_total_capture_result__physical_camera_total_results.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
pub fn TotalCaptureResult::physical_camera_total_results_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] TotalCaptureResult::cast(
  obj : T,
) -> TotalCaptureResult? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#getCameraId()>
pub fn TotalCaptureResult::camera_id(
  self : TotalCaptureResult,
) -> String raise @JniRuntime.JniError {
  self.as_capture_result().camera_id()
}

///|
/// signature: <T:Ljava/lang/Object;>(Landroid/hardware/camera2/CaptureResult$Key<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#get(android.hardware.camera2.CaptureResult.Key)>
pub fn[T : @JniRuntime.JavaObject] TotalCaptureResult::get(
  self : TotalCaptureResult,
  key : CaptureResult_Key[T],
) -> T? {
  self.as_capture_result().get(key)
}

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/CaptureResult$Key<*>;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#getKeys()>
pub fn TotalCaptureResult::keys(
  self : TotalCaptureResult,
) -> @JavaUtil.List[CaptureResult_Key[@JniRuntime.JObject]] {
  self.as_capture_result().keys()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#getRequest()>
pub fn TotalCaptureResult::request(self : TotalCaptureResult) -> CaptureRequest {
  self.as_capture_result().request()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#getFrameNumber()>
pub fn TotalCaptureResult::frame_number(self : TotalCaptureResult) -> Int64 {
  self.as_capture_result().frame_number()
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult#getSequenceId()>
pub fn TotalCaptureResult::sequence_id(self : TotalCaptureResult) -> Int32 {
  self.as_capture_result().sequence_id()
}
