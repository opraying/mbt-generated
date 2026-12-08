///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination>
/// java: android.hardware.camera2.params.MandatoryStreamCombination
pub struct MandatoryStreamCombination(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MandatoryStreamCombination with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MandatoryStreamCombination with fn from_jobject(
  obj,
) {
  MandatoryStreamCombination(obj)
}

///|
pub impl @JniRuntime.JavaObject for MandatoryStreamCombination with fn static_class_name() {
  Some(b"android/hardware/camera2/params/MandatoryStreamCombination")
}

///|
pub impl Eq for MandatoryStreamCombination with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MandatoryStreamCombination with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MandatoryStreamCombination with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MandatoryStreamCombination with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MandatoryStreamCombination with Eq::{equal, not_equal}

///|
pub extend MandatoryStreamCombination with Hash::{hash_combine, hash}

///|
pub extend MandatoryStreamCombination with Show::{output, to_string}

///|
pub impl @debug.Debug for MandatoryStreamCombination with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MandatoryStreamCombination",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MandatoryStreamCombination with @debug.Debug::{to_repr}

///|
pub(open) trait IsMandatoryStreamCombination {
  fn as_mandatory_stream_combination(Self) -> MandatoryStreamCombination
}

///|
pub impl IsMandatoryStreamCombination for MandatoryStreamCombination with fn as_mandatory_stream_combination(
  self,
) {
  self
}

///|
pub extend MandatoryStreamCombination with IsMandatoryStreamCombination::{
  as_mandatory_stream_combination,
}

///|
pub impl @JavaLang.IsObject for MandatoryStreamCombination with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MandatoryStreamCombination with @JavaLang.IsObject::{as_object}

///|
let m_mandatory_stream_combination__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination", b"getDescription",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination#getDescription()>
pub fn MandatoryStreamCombination::description(
  self : MandatoryStreamCombination,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_mandatory_stream_combination__description.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn MandatoryStreamCombination::description_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_mandatory_stream_combination__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MandatoryStreamCombination::equals(
  self : MandatoryStreamCombination,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_mandatory_stream_combination__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn MandatoryStreamCombination::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_mandatory_stream_combination__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination", b"hashCode", b"()I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination#hashCode()>
pub fn MandatoryStreamCombination::hash_code(
  self : MandatoryStreamCombination,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_mandatory_stream_combination__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn MandatoryStreamCombination::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_mandatory_stream_combination__is_reprocessable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination", b"isReprocessable",
  b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination#isReprocessable()>
pub fn MandatoryStreamCombination::is_reprocessable(
  self : MandatoryStreamCombination,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_mandatory_stream_combination__is_reprocessable.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn MandatoryStreamCombination::is_reprocessable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_mandatory_stream_combination__streams_information : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/MandatoryStreamCombination", b"getStreamsInformation",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/params/MandatoryStreamCombination$MandatoryStreamInformation;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/MandatoryStreamCombination#getStreamsInformation()>
pub fn MandatoryStreamCombination::streams_information(
  self : MandatoryStreamCombination,
) -> @JavaUtil.List[MandatoryStreamCombination_MandatoryStreamInformation] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_mandatory_stream_combination__streams_information.invoke_obj_0(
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
pub fn MandatoryStreamCombination::streams_information_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MandatoryStreamCombination::cast(
  obj : T,
) -> MandatoryStreamCombination? {
  @JniRuntime.cast(obj.as_jobject())
}
