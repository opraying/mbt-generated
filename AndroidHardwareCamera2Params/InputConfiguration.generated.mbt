///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/InputConfiguration>
/// java: android.hardware.camera2.params.InputConfiguration
pub struct InputConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputConfiguration with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputConfiguration with fn from_jobject(obj) {
  InputConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputConfiguration with fn static_class_name() {
  Some(b"android/hardware/camera2/params/InputConfiguration")
}

///|
pub impl Eq for InputConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputConfiguration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputConfiguration with Eq::{equal, not_equal}

///|
pub extend InputConfiguration with Hash::{hash_combine, hash}

///|
pub extend InputConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for InputConfiguration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputConfiguration {
  fn as_input_configuration(Self) -> InputConfiguration
}

///|
pub impl IsInputConfiguration for InputConfiguration with fn as_input_configuration(
  self,
) {
  self
}

///|
pub extend InputConfiguration with IsInputConfiguration::{
  as_input_configuration,
}

///|
pub impl @JavaLang.IsObject for InputConfiguration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputConfiguration with @JavaLang.IsObject::{as_object}

///|
let m_input_configuration__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/InputConfiguration", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/InputConfiguration#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InputConfiguration::equals(
  self : InputConfiguration,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_input_configuration__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_input_configuration__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/InputConfiguration", b"getFormat", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/InputConfiguration#getFormat()>
pub fn InputConfiguration::format(self : InputConfiguration) -> Int32 {
  let value = m_input_configuration__format.invoke_i32_0(self.0)
  value
}

///|
let m_input_configuration__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/InputConfiguration", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/InputConfiguration#hashCode()>
pub fn InputConfiguration::hash_code(self : InputConfiguration) -> Int32 {
  let value = m_input_configuration__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_input_configuration__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/InputConfiguration", b"getHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/InputConfiguration#getHeight()>
pub fn InputConfiguration::height(self : InputConfiguration) -> Int32 {
  let value = m_input_configuration__height.invoke_i32_0(self.0)
  value
}

///|
let m_input_configuration__is_multi_resolution : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/InputConfiguration", b"isMultiResolution", b"()Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/InputConfiguration#isMultiResolution()>
pub fn InputConfiguration::is_multi_resolution(
  self : InputConfiguration,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_input_configuration__is_multi_resolution.invoke_bool_0(self.0)
  value
}

///|
pub fn InputConfiguration::is_multi_resolution_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_configuration__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/InputConfiguration", b"<init>", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/InputConfiguration#InputConfiguration(int,%20int,%20int)>
pub fn InputConfiguration::new(
  width : Int32,
  height : Int32,
  format : Int32,
) -> InputConfiguration {
  let args = m_input_configuration__new.borrow_args(3)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, format)
  let made = m_input_configuration__new.invoke_new(args)
  m_input_configuration__new.release_args()
  match made {
    Some(obj) => InputConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_configuration__new_collection_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/InputConfiguration", b"<init>", b"(Ljava/util/Collection;I)V",
  false,
)

///|
/// signature: (Ljava/util/Collection<Landroid/hardware/camera2/params/MultiResolutionStreamInfo;>;I)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/InputConfiguration#InputConfiguration(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] InputConfiguration::new_collection_int(
  multi_resolution_inputs : T,
  format : Int32,
) -> InputConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_input_configuration__new_collection_int.borrow_args(2)
  let held0 = multi_resolution_inputs.as_collection().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  let made = m_input_configuration__new_collection_int.invoke_new(args)
  m_input_configuration__new_collection_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => InputConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn InputConfiguration::new_collection_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_input_configuration__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/InputConfiguration", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/InputConfiguration#toString()>
pub fn InputConfiguration::to_string_(self : InputConfiguration) -> String? {
  let value = m_input_configuration__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_input_configuration__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/InputConfiguration", b"getWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/InputConfiguration#getWidth()>
pub fn InputConfiguration::width(self : InputConfiguration) -> Int32 {
  let value = m_input_configuration__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] InputConfiguration::cast(
  obj : T,
) -> InputConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}
