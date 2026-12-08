///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration>
/// java: android.hardware.camera2.params.ExtensionSessionConfiguration
pub struct ExtensionSessionConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExtensionSessionConfiguration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExtensionSessionConfiguration with fn from_jobject(
  obj,
) {
  ExtensionSessionConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExtensionSessionConfiguration with fn static_class_name() {
  Some(b"android/hardware/camera2/params/ExtensionSessionConfiguration")
}

///|
pub impl Eq for ExtensionSessionConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExtensionSessionConfiguration with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExtensionSessionConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExtensionSessionConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExtensionSessionConfiguration with Eq::{equal, not_equal}

///|
pub extend ExtensionSessionConfiguration with Hash::{hash_combine, hash}

///|
pub extend ExtensionSessionConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for ExtensionSessionConfiguration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExtensionSessionConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExtensionSessionConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsExtensionSessionConfiguration {
  fn as_extension_session_configuration(Self) -> ExtensionSessionConfiguration
}

///|
pub impl IsExtensionSessionConfiguration for ExtensionSessionConfiguration with fn as_extension_session_configuration(
  self,
) {
  self
}

///|
pub extend ExtensionSessionConfiguration with IsExtensionSessionConfiguration::{
  as_extension_session_configuration,
}

///|
pub impl @JavaLang.IsObject for ExtensionSessionConfiguration with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExtensionSessionConfiguration with @JavaLang.IsObject::{as_object}

///|
let m_extension_session_configuration__clear_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ExtensionSessionConfiguration", b"clearColorSpace",
  b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration#clearColorSpace()>
pub fn ExtensionSessionConfiguration::clear_color_space(
  self : ExtensionSessionConfiguration,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_extension_session_configuration__clear_color_space.invoke_void_0(self.0)
}

///|
pub fn ExtensionSessionConfiguration::clear_color_space_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_extension_session_configuration__color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ExtensionSessionConfiguration", b"getColorSpace",
  b"()Landroid/graphics/ColorSpace;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration#getColorSpace()>
pub fn ExtensionSessionConfiguration::color_space(
  self : ExtensionSessionConfiguration,
) -> @AndroidGraphics.ColorSpace? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_extension_session_configuration__color_space.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorSpace::from_jobject(obj))
  }
}

///|
pub fn ExtensionSessionConfiguration::color_space_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_extension_session_configuration__executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ExtensionSessionConfiguration", b"getExecutor",
  b"()Ljava/util/concurrent/Executor;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration#getExecutor()>
pub fn ExtensionSessionConfiguration::executor(
  self : ExtensionSessionConfiguration,
) -> @JavaUtilConcurrent.Executor raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_extension_session_configuration__executor.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilConcurrent.Executor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilConcurrent.Executor::from_jobject(obj)
  }
}

///|
pub fn ExtensionSessionConfiguration::executor_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_extension_session_configuration__extension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ExtensionSessionConfiguration", b"getExtension",
  b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration#getExtension()>
pub fn ExtensionSessionConfiguration::extension(
  self : ExtensionSessionConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_extension_session_configuration__extension.invoke_i32_0(self.0)
  value
}

///|
pub fn ExtensionSessionConfiguration::extension_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_extension_session_configuration__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ExtensionSessionConfiguration", b"<init>", b"(ILjava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraExtensionSession$StateCallback;)V",
  false,
)

///|
/// signature: (ILjava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraExtensionSession$StateCallback;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration#ExtensionSessionConfiguration(int,%20java.util.List,%20java.util.concurrent.Executor,%20android.hardware.camera2.CameraExtensionSession.StateCallback)>
pub fn[T1 : @JavaUtil.IsList, T2 : @JavaUtilConcurrent.IsExecutor] ExtensionSessionConfiguration::new(
  extension : Int32,
  outputs : T1,
  executor : T2,
  listener : @JniRuntime.JObject,
) -> ExtensionSessionConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_extension_session_configuration__new.borrow_args(4)
  args.set_i32(0, extension)
  let held1 = outputs.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener.as_jobject()
  args.set_obj(3, held3)
  let made = m_extension_session_configuration__new.invoke_new(args)
  m_extension_session_configuration__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ExtensionSessionConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExtensionSessionConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ExtensionSessionConfiguration::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_extension_session_configuration__output_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ExtensionSessionConfiguration", b"getOutputConfigurations",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration#getOutputConfigurations()>
pub fn ExtensionSessionConfiguration::output_configurations(
  self : ExtensionSessionConfiguration,
) -> @JavaUtil.List[OutputConfiguration] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_extension_session_configuration__output_configurations.invoke_obj_0(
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
pub fn ExtensionSessionConfiguration::output_configurations_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_extension_session_configuration__postview_output_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ExtensionSessionConfiguration", b"getPostviewOutputConfiguration",
  b"()Landroid/hardware/camera2/params/OutputConfiguration;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration#getPostviewOutputConfiguration()>
pub fn ExtensionSessionConfiguration::postview_output_configuration(
  self : ExtensionSessionConfiguration,
) -> OutputConfiguration? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_extension_session_configuration__postview_output_configuration.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(OutputConfiguration::from_jobject(obj))
  }
}

///|
pub fn ExtensionSessionConfiguration::postview_output_configuration_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_extension_session_configuration__set_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ExtensionSessionConfiguration", b"setColorSpace",
  b"(Landroid/graphics/ColorSpace$Named;)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration#setColorSpace(android.graphics.ColorSpace.Named)>
pub fn[T : @AndroidGraphics.IsColorSpace_Named] ExtensionSessionConfiguration::set_color_space(
  self : ExtensionSessionConfiguration,
  color_space : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_extension_session_configuration__set_color_space.invoke_void_obj(
    self.0,
    color_space.as_color_space_named().as_jobject(),
  )
}

///|
pub fn ExtensionSessionConfiguration::set_color_space_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_extension_session_configuration__set_postview_output_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ExtensionSessionConfiguration", b"setPostviewOutputConfiguration",
  b"(Landroid/hardware/camera2/params/OutputConfiguration;)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration#setPostviewOutputConfiguration(android.hardware.camera2.params.OutputConfiguration)>
pub fn[T : IsOutputConfiguration] ExtensionSessionConfiguration::set_postview_output_configuration(
  self : ExtensionSessionConfiguration,
  postview_output : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match postview_output {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_output_configuration().as_jobject()
  }
  m_extension_session_configuration__set_postview_output_configuration.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn ExtensionSessionConfiguration::set_postview_output_configuration_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_extension_session_configuration__state_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/ExtensionSessionConfiguration", b"getStateCallback",
  b"()Landroid/hardware/camera2/CameraExtensionSession$StateCallback;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/ExtensionSessionConfiguration#getStateCallback()>
pub fn ExtensionSessionConfiguration::state_callback(
  self : ExtensionSessionConfiguration,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_extension_session_configuration__state_callback.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn ExtensionSessionConfiguration::state_callback_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ExtensionSessionConfiguration::cast(
  obj : T,
) -> ExtensionSessionConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}
