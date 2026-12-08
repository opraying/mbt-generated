///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamConfigurationMap>
/// java: android.hardware.camera2.params.MultiResolutionStreamConfigurationMap
pub struct MultiResolutionStreamConfigurationMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MultiResolutionStreamConfigurationMap with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MultiResolutionStreamConfigurationMap with fn from_jobject(
  obj,
) {
  MultiResolutionStreamConfigurationMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for MultiResolutionStreamConfigurationMap with fn static_class_name() {
  Some(b"android/hardware/camera2/params/MultiResolutionStreamConfigurationMap")
}

///|
pub impl Eq for MultiResolutionStreamConfigurationMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MultiResolutionStreamConfigurationMap with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MultiResolutionStreamConfigurationMap with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MultiResolutionStreamConfigurationMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MultiResolutionStreamConfigurationMap with Eq::{equal, not_equal}

///|
pub extend MultiResolutionStreamConfigurationMap with Hash::{hash_combine, hash}

///|
pub extend MultiResolutionStreamConfigurationMap with Show::{output, to_string}

///|
pub impl @debug.Debug for MultiResolutionStreamConfigurationMap with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MultiResolutionStreamConfigurationMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MultiResolutionStreamConfigurationMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsMultiResolutionStreamConfigurationMap {
  fn as_multi_resolution_stream_configuration_map(Self) -> MultiResolutionStreamConfigurationMap
}

///|
pub impl IsMultiResolutionStreamConfigurationMap for MultiResolutionStreamConfigurationMap with fn as_multi_resolution_stream_configuration_map(
  self,
) {
  self
}

///|
pub extend MultiResolutionStreamConfigurationMap with IsMultiResolutionStreamConfigurationMap::{
  as_multi_resolution_stream_configuration_map,
}

///|
pub impl @JavaLang.IsObject for MultiResolutionStreamConfigurationMap with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MultiResolutionStreamConfigurationMap with @JavaLang.IsObject::{
  as_object,
}

///|
let m_multi_resolution_stream_configuration_map__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamConfigurationMap", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamConfigurationMap#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MultiResolutionStreamConfigurationMap::equals(
  self : MultiResolutionStreamConfigurationMap,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_configuration_map__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn MultiResolutionStreamConfigurationMap::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_configuration_map__get_input_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamConfigurationMap", b"getInputInfo",
  b"(I)Ljava/util/Collection;", false,
)

///|
/// signature: (I)Ljava/util/Collection<Landroid/hardware/camera2/params/MultiResolutionStreamInfo;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamConfigurationMap#getInputInfo(int)>
pub fn MultiResolutionStreamConfigurationMap::get_input_info(
  self : MultiResolutionStreamConfigurationMap,
  format : Int32,
) -> @JavaUtil.Collection[MultiResolutionStreamInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_configuration_map__get_input_info.invoke_obj_i32(
    self.0,
    format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
pub fn MultiResolutionStreamConfigurationMap::get_input_info_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_configuration_map__get_output_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamConfigurationMap", b"getOutputInfo",
  b"(I)Ljava/util/Collection;", false,
)

///|
/// signature: (I)Ljava/util/Collection<Landroid/hardware/camera2/params/MultiResolutionStreamInfo;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamConfigurationMap#getOutputInfo(int)>
pub fn MultiResolutionStreamConfigurationMap::get_output_info(
  self : MultiResolutionStreamConfigurationMap,
  format : Int32,
) -> @JavaUtil.Collection[MultiResolutionStreamInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_configuration_map__get_output_info.invoke_obj_i32(
    self.0,
    format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
pub fn MultiResolutionStreamConfigurationMap::get_output_info_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_configuration_map__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamConfigurationMap", b"hashCode",
  b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamConfigurationMap#hashCode()>
pub fn MultiResolutionStreamConfigurationMap::hash_code(
  self : MultiResolutionStreamConfigurationMap,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_configuration_map__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MultiResolutionStreamConfigurationMap::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_configuration_map__input_formats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamConfigurationMap", b"getInputFormats",
  b"()[I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamConfigurationMap#getInputFormats()>
pub fn MultiResolutionStreamConfigurationMap::input_formats(
  self : MultiResolutionStreamConfigurationMap,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_configuration_map__input_formats.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn MultiResolutionStreamConfigurationMap::input_formats_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_configuration_map__output_formats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamConfigurationMap", b"getOutputFormats",
  b"()[I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamConfigurationMap#getOutputFormats()>
pub fn MultiResolutionStreamConfigurationMap::output_formats(
  self : MultiResolutionStreamConfigurationMap,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_configuration_map__output_formats.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn MultiResolutionStreamConfigurationMap::output_formats_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_stream_configuration_map__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MultiResolutionStreamConfigurationMap", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MultiResolutionStreamConfigurationMap#toString()>
pub fn MultiResolutionStreamConfigurationMap::to_string_(
  self : MultiResolutionStreamConfigurationMap,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_stream_configuration_map__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn MultiResolutionStreamConfigurationMap::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MultiResolutionStreamConfigurationMap::cast(
  obj : T,
) -> MultiResolutionStreamConfigurationMap? {
  @JniRuntime.cast(obj.as_jobject())
}
