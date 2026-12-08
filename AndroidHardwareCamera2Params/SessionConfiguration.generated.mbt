///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration>
/// java: android.hardware.camera2.params.SessionConfiguration
pub struct SessionConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SessionConfiguration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SessionConfiguration with fn from_jobject(
  obj,
) {
  SessionConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for SessionConfiguration with fn static_class_name() {
  Some(b"android/hardware/camera2/params/SessionConfiguration")
}

///|
pub impl Eq for SessionConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SessionConfiguration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SessionConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SessionConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SessionConfiguration with Eq::{equal, not_equal}

///|
pub extend SessionConfiguration with Hash::{hash_combine, hash}

///|
pub extend SessionConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for SessionConfiguration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SessionConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SessionConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsSessionConfiguration {
  fn as_session_configuration(Self) -> SessionConfiguration
}

///|
pub impl IsSessionConfiguration for SessionConfiguration with fn as_session_configuration(
  self,
) {
  self
}

///|
pub extend SessionConfiguration with IsSessionConfiguration::{
  as_session_configuration,
}

///|
pub impl @AndroidOs.IsParcelable for SessionConfiguration with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SessionConfiguration with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SessionConfiguration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SessionConfiguration with @JavaLang.IsObject::{as_object}

///|
let f_session_configuration__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/hardware/camera2/params/SessionConfiguration;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#CREATOR>
pub fn SessionConfiguration::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_session_configuration__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn SessionConfiguration::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#SESSION_HIGH_SPEED>
pub const SessionConfiguration_SESSION_HIGH_SPEED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#SESSION_REGULAR>
pub const SessionConfiguration_SESSION_REGULAR : Int32 = 0

///|
let m_session_configuration__clear_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"clearColorSpace", b"()V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#clearColorSpace()>
pub fn SessionConfiguration::clear_color_space(
  self : SessionConfiguration,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_session_configuration__clear_color_space.invoke_void_0(self.0)
}

///|
pub fn SessionConfiguration::clear_color_space_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_session_configuration__color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"getColorSpace", b"()Landroid/graphics/ColorSpace;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#getColorSpace()>
pub fn SessionConfiguration::color_space(
  self : SessionConfiguration,
) -> @AndroidGraphics.ColorSpace? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_session_configuration__color_space.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorSpace::from_jobject(obj))
  }
}

///|
pub fn SessionConfiguration::color_space_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_session_configuration__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#describeContents()>
pub fn SessionConfiguration::describe_contents(
  self : SessionConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session_configuration__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn SessionConfiguration::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session_configuration__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SessionConfiguration::equals(
  self : SessionConfiguration,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_session_configuration__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn SessionConfiguration::equals_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"getExecutor", b"()Ljava/util/concurrent/Executor;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#getExecutor()>
pub fn SessionConfiguration::executor(
  self : SessionConfiguration,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_session_configuration__executor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilConcurrent.Executor::from_jobject(obj))
  }
}

///|
pub fn SessionConfiguration::executor_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"hashCode", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#hashCode()>
pub fn SessionConfiguration::hash_code(
  self : SessionConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_session_configuration__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn SessionConfiguration::hash_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__input_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"getInputConfiguration",
  b"()Landroid/hardware/camera2/params/InputConfiguration;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#getInputConfiguration()>
pub fn SessionConfiguration::input_configuration(
  self : SessionConfiguration,
) -> InputConfiguration? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_session_configuration__input_configuration.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InputConfiguration::from_jobject(obj))
  }
}

///|
pub fn SessionConfiguration::input_configuration_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"<init>", b"(ILjava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V",
  false,
)

///|
/// signature: (ILjava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#SessionConfiguration(int,%20java.util.List,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraCaptureSession.StateCallback)>
pub fn[T1 : @JavaUtil.IsList, T2 : @JavaUtilConcurrent.IsExecutor] SessionConfiguration::new(
  session_type : Int32,
  outputs : T1,
  executor : T2,
  cb : @JniRuntime.JObject,
) -> SessionConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_session_configuration__new.borrow_args(4)
  args.set_i32(0, session_type)
  let held1 = outputs.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = cb.as_jobject()
  args.set_obj(3, held3)
  let made = m_session_configuration__new.invoke_new(args)
  m_session_configuration__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => SessionConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SessionConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SessionConfiguration::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__new_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"<init>", b"(ILjava/util/List;)V",
  false,
)

///|
/// signature: (ILjava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#SessionConfiguration(int,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] SessionConfiguration::new_ret_void(
  session_type : Int32,
  outputs : T,
) -> SessionConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_session_configuration__new_ret_void.borrow_args(2)
  args.set_i32(0, session_type)
  let held1 = outputs.as_list().as_jobject()
  args.set_obj(1, held1)
  let made = m_session_configuration__new_ret_void.invoke_new(args)
  m_session_configuration__new_ret_void.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SessionConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SessionConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SessionConfiguration::new_ret_void_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_session_configuration__output_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"getOutputConfigurations",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#getOutputConfigurations()>
pub fn SessionConfiguration::output_configurations(
  self : SessionConfiguration,
) -> @JavaUtil.List[OutputConfiguration]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_session_configuration__output_configurations.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn SessionConfiguration::output_configurations_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__session_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"getSessionParameters",
  b"()Landroid/hardware/camera2/CaptureRequest;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#getSessionParameters()>
pub fn SessionConfiguration::session_parameters(
  self : SessionConfiguration,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_session_configuration__session_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn SessionConfiguration::session_parameters_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__session_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"getSessionType", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#getSessionType()>
pub fn SessionConfiguration::session_type(
  self : SessionConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_session_configuration__session_type.invoke_i32_0(self.0)
  value
}

///|
pub fn SessionConfiguration::session_type_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__set_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"setColorSpace", b"(Landroid/graphics/ColorSpace$Named;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#setColorSpace(android.graphics.ColorSpace.Named)>
pub fn[T : @AndroidGraphics.IsColorSpace_Named] SessionConfiguration::set_color_space(
  self : SessionConfiguration,
  color_space : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_session_configuration__set_color_space.invoke_void_obj(
    self.0,
    color_space.as_color_space_named().as_jobject(),
  )
}

///|
pub fn SessionConfiguration::set_color_space_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_session_configuration__set_input_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"setInputConfiguration",
  b"(Landroid/hardware/camera2/params/InputConfiguration;)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#setInputConfiguration(android.hardware.camera2.params.InputConfiguration)>
pub fn[T : IsInputConfiguration] SessionConfiguration::set_input_configuration(
  self : SessionConfiguration,
  input : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_session_configuration__set_input_configuration.invoke_void_obj(
    self.0,
    input.as_input_configuration().as_jobject(),
  )
}

///|
pub fn SessionConfiguration::set_input_configuration_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__set_session_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"setSessionParameters",
  b"(Landroid/hardware/camera2/CaptureRequest;)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#setSessionParameters(android.hardware.camera2.CaptureRequest)>
pub fn SessionConfiguration::set_session_parameters(
  self : SessionConfiguration,
  params : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_session_configuration__set_session_parameters.invoke_void_obj(
    self.0,
    params.as_jobject(),
  )
}

///|
pub fn SessionConfiguration::set_session_parameters_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__set_state_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"setStateCallback", b"(Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#setStateCallback(java.util.concurrent.Executor,%20android.hardware.camera2.CameraCaptureSession.StateCallback)>
pub fn[T : @JavaUtilConcurrent.IsExecutor] SessionConfiguration::set_state_callback(
  self : SessionConfiguration,
  executor : T,
  cb : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_session_configuration__set_state_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    cb.as_jobject(),
  )
}

///|
pub fn SessionConfiguration::set_state_callback_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_session_configuration__state_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"getStateCallback", b"()Landroid/hardware/camera2/CameraCaptureSession$StateCallback;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#getStateCallback()>
pub fn SessionConfiguration::state_callback(
  self : SessionConfiguration,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_session_configuration__state_callback.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn SessionConfiguration::state_callback_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_session_configuration__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/SessionConfiguration", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/SessionConfiguration#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SessionConfiguration::write_to_parcel(
  self : SessionConfiguration,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_session_configuration__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn SessionConfiguration::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] SessionConfiguration::cast(
  obj : T,
) -> SessionConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}
