///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation>
/// java: android.hardware.camera2.params.MandatoryStreamCombination$MandatoryStreamInformation
pub struct MandatoryStreamCombination_MandatoryStreamInformation(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for MandatoryStreamCombination_MandatoryStreamInformation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MandatoryStreamCombination_MandatoryStreamInformation with fn from_jobject(
  obj,
) {
  MandatoryStreamCombination_MandatoryStreamInformation(obj)
}

///|
pub impl @JniRuntime.JavaObject for MandatoryStreamCombination_MandatoryStreamInformation with fn static_class_name() {
  Some(
    b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  )
}

///|
pub impl Eq for MandatoryStreamCombination_MandatoryStreamInformation with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MandatoryStreamCombination_MandatoryStreamInformation with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MandatoryStreamCombination_MandatoryStreamInformation with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MandatoryStreamCombination_MandatoryStreamInformation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MandatoryStreamCombination_MandatoryStreamInformation with Eq::{
  equal,
  not_equal,
}

///|
pub extend MandatoryStreamCombination_MandatoryStreamInformation with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MandatoryStreamCombination_MandatoryStreamInformation with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MandatoryStreamCombination_MandatoryStreamInformation with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MandatoryStreamCombination_MandatoryStreamInformation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MandatoryStreamCombination_MandatoryStreamInformation with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMandatoryStreamCombination_MandatoryStreamInformation {
  fn as_mandatory_stream_combination_mandatory_stream_information(Self) -> MandatoryStreamCombination_MandatoryStreamInformation
}

///|
pub impl IsMandatoryStreamCombination_MandatoryStreamInformation for MandatoryStreamCombination_MandatoryStreamInformation with fn as_mandatory_stream_combination_mandatory_stream_information(
  self,
) {
  self
}

///|
pub extend MandatoryStreamCombination_MandatoryStreamInformation with IsMandatoryStreamCombination_MandatoryStreamInformation::{
  as_mandatory_stream_combination_mandatory_stream_information,
}

///|
pub impl @JavaLang.IsObject for MandatoryStreamCombination_MandatoryStreamInformation with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MandatoryStreamCombination_MandatoryStreamInformation with @JavaLang.IsObject::{
  as_object,
}

///|
let m_mandatory_stream_combination_mandatory_stream_information__available_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  b"getAvailableSizes", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/util/Size;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation#getAvailableSizes()>
pub fn MandatoryStreamCombination_MandatoryStreamInformation::available_sizes(
  self : MandatoryStreamCombination_MandatoryStreamInformation,
) -> @JavaUtil.List[@AndroidUtil.Size] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_mandatory_stream_combination_mandatory_stream_information__available_sizes.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MandatoryStreamCombination_MandatoryStreamInformation::available_sizes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_mandatory_stream_combination_mandatory_stream_information__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MandatoryStreamCombination_MandatoryStreamInformation::equals(
  self : MandatoryStreamCombination_MandatoryStreamInformation,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_mandatory_stream_combination_mandatory_stream_information__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn MandatoryStreamCombination_MandatoryStreamInformation::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_mandatory_stream_combination_mandatory_stream_information__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  b"getFormat", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation#getFormat()>
pub fn MandatoryStreamCombination_MandatoryStreamInformation::format(
  self : MandatoryStreamCombination_MandatoryStreamInformation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_mandatory_stream_combination_mandatory_stream_information__format.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MandatoryStreamCombination_MandatoryStreamInformation::format_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_mandatory_stream_combination_mandatory_stream_information__get10bit_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  b"get10BitFormat", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation#get10BitFormat()>
pub fn MandatoryStreamCombination_MandatoryStreamInformation::get10bit_format(
  self : MandatoryStreamCombination_MandatoryStreamInformation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_mandatory_stream_combination_mandatory_stream_information__get10bit_format.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MandatoryStreamCombination_MandatoryStreamInformation::get10bit_format_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_mandatory_stream_combination_mandatory_stream_information__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation#hashCode()>
pub fn MandatoryStreamCombination_MandatoryStreamInformation::hash_code(
  self : MandatoryStreamCombination_MandatoryStreamInformation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_mandatory_stream_combination_mandatory_stream_information__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MandatoryStreamCombination_MandatoryStreamInformation::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_mandatory_stream_combination_mandatory_stream_information__is10bit_capable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  b"is10BitCapable", b"()Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation#is10BitCapable()>
pub fn MandatoryStreamCombination_MandatoryStreamInformation::is10bit_capable(
  self : MandatoryStreamCombination_MandatoryStreamInformation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_mandatory_stream_combination_mandatory_stream_information__is10bit_capable.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn MandatoryStreamCombination_MandatoryStreamInformation::is10bit_capable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_mandatory_stream_combination_mandatory_stream_information__is_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  b"isInput", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation#isInput()>
pub fn MandatoryStreamCombination_MandatoryStreamInformation::is_input(
  self : MandatoryStreamCombination_MandatoryStreamInformation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_mandatory_stream_combination_mandatory_stream_information__is_input.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn MandatoryStreamCombination_MandatoryStreamInformation::is_input_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_mandatory_stream_combination_mandatory_stream_information__is_maximum_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  b"isMaximumSize", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation#isMaximumSize()>
pub fn MandatoryStreamCombination_MandatoryStreamInformation::is_maximum_size(
  self : MandatoryStreamCombination_MandatoryStreamInformation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_mandatory_stream_combination_mandatory_stream_information__is_maximum_size.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn MandatoryStreamCombination_MandatoryStreamInformation::is_maximum_size_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_mandatory_stream_combination_mandatory_stream_information__is_ultra_high_resolution : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  b"isUltraHighResolution", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation#isUltraHighResolution()>
pub fn MandatoryStreamCombination_MandatoryStreamInformation::is_ultra_high_resolution(
  self : MandatoryStreamCombination_MandatoryStreamInformation,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_mandatory_stream_combination_mandatory_stream_information__is_ultra_high_resolution.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn MandatoryStreamCombination_MandatoryStreamInformation::is_ultra_high_resolution_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_mandatory_stream_combination_mandatory_stream_information__stream_use_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation",
  b"getStreamUseCase", b"()J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination.MandatoryStreamInformation#getStreamUseCase()>
pub fn MandatoryStreamCombination_MandatoryStreamInformation::stream_use_case(
  self : MandatoryStreamCombination_MandatoryStreamInformation,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_mandatory_stream_combination_mandatory_stream_information__stream_use_case.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn MandatoryStreamCombination_MandatoryStreamInformation::stream_use_case_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] MandatoryStreamCombination_MandatoryStreamInformation::cast(
  obj : T,
) -> MandatoryStreamCombination_MandatoryStreamInformation? {
  @JniRuntime.cast(obj.as_jobject())
}
