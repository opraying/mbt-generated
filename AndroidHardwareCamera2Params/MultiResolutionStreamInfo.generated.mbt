///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamInfo>
/// java: android.hardware.camera2.params.MultiResolutionStreamInfo
pub struct MultiResolutionStreamInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MultiResolutionStreamInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MultiResolutionStreamInfo with fn from_jobject(
  obj,
) {
  MultiResolutionStreamInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MultiResolutionStreamInfo with fn static_class_name() {
  Some(b"android/hardware/camera2/params/MultiResolutionStreamInfo")
}

///|
pub impl Eq for MultiResolutionStreamInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MultiResolutionStreamInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MultiResolutionStreamInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MultiResolutionStreamInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MultiResolutionStreamInfo with Eq::{equal, not_equal}

///|
pub extend MultiResolutionStreamInfo with Hash::{hash_combine, hash}

///|
pub extend MultiResolutionStreamInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MultiResolutionStreamInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MultiResolutionStreamInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MultiResolutionStreamInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMultiResolutionStreamInfo {
  fn as_multi_resolution_stream_info(Self) -> MultiResolutionStreamInfo
}

///|
pub impl IsMultiResolutionStreamInfo for MultiResolutionStreamInfo with fn as_multi_resolution_stream_info(
  self,
) {
  self
}

///|
pub extend MultiResolutionStreamInfo with IsMultiResolutionStreamInfo::{
  as_multi_resolution_stream_info,
}

///|
pub impl @JavaLang.IsObject for MultiResolutionStreamInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MultiResolutionStreamInfo with @JavaLang.IsObject::{as_object}

///|
let m_multi_resolution_stream_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MultiResolutionStreamInfo::equals(
  self : MultiResolutionStreamInfo,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_info__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn MultiResolutionStreamInfo::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamInfo", b"hashCode", b"()I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamInfo#hashCode()>
pub fn MultiResolutionStreamInfo::hash_code(
  self : MultiResolutionStreamInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn MultiResolutionStreamInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_info__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamInfo", b"getHeight", b"()I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamInfo#getHeight()>
pub fn MultiResolutionStreamInfo::height(
  self : MultiResolutionStreamInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_info__height.invoke_i32_0(self.0)
  value
}

///|
pub fn MultiResolutionStreamInfo::height_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamInfo", b"<init>", b"(IILjava/lang/String;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamInfo#MultiResolutionStreamInfo(int,%20int,%20java.lang.String)>
pub fn MultiResolutionStreamInfo::new(
  stream_width : Int32,
  stream_height : Int32,
  physical_camera_id : String,
) -> MultiResolutionStreamInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_multi_resolution_stream_info__new.borrow_args(3)
  args.set_i32(0, stream_width)
  args.set_i32(1, stream_height)
  args.set_string(2, physical_camera_id)
  let made = m_multi_resolution_stream_info__new.invoke_new(args)
  args.drop_locals()
  m_multi_resolution_stream_info__new.release_args()
  match made {
    Some(obj) => MultiResolutionStreamInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MultiResolutionStreamInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MultiResolutionStreamInfo::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_info__physical_camera_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamInfo", b"getPhysicalCameraId",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamInfo#getPhysicalCameraId()>
pub fn MultiResolutionStreamInfo::physical_camera_id(
  self : MultiResolutionStreamInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_info__physical_camera_id.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MultiResolutionStreamInfo::physical_camera_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_info__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamInfo", b"getWidth", b"()I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamInfo#getWidth()>
pub fn MultiResolutionStreamInfo::width(
  self : MultiResolutionStreamInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_info__width.invoke_i32_0(self.0)
  value
}

///|
pub fn MultiResolutionStreamInfo::width_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MultiResolutionStreamInfo::cast(
  obj : T,
) -> MultiResolutionStreamInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
