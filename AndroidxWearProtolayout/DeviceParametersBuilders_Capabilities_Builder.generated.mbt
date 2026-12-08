///|
/// Builder for `Capabilities`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.Capabilities.Builder>
/// java: androidx.wear.protolayout.DeviceParametersBuilders$Capabilities$Builder
pub struct DeviceParametersBuilders_Capabilities_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_Capabilities_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_Capabilities_Builder with fn from_jobject(
  obj,
) {
  DeviceParametersBuilders_Capabilities_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_Capabilities_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/DeviceParametersBuilders$Capabilities$Builder",
  )
}

///|
pub impl Eq for DeviceParametersBuilders_Capabilities_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersBuilders_Capabilities_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersBuilders_Capabilities_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersBuilders_Capabilities_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersBuilders_Capabilities_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DeviceParametersBuilders_Capabilities_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DeviceParametersBuilders_Capabilities_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DeviceParametersBuilders_Capabilities_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceParametersBuilders_Capabilities_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersBuilders_Capabilities_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDeviceParametersBuilders_Capabilities_Builder {
  fn as_device_parameters_builders_capabilities_builder(Self) -> DeviceParametersBuilders_Capabilities_Builder
}

///|
pub impl IsDeviceParametersBuilders_Capabilities_Builder for DeviceParametersBuilders_Capabilities_Builder with fn as_device_parameters_builders_capabilities_builder(
  self,
) {
  self
}

///|
pub extend DeviceParametersBuilders_Capabilities_Builder with IsDeviceParametersBuilders_Capabilities_Builder::{
  as_device_parameters_builders_capabilities_builder,
}

///|
pub impl @JavaLang.IsObject for DeviceParametersBuilders_Capabilities_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeviceParametersBuilders_Capabilities_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_device_parameters_builders_capabilities_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$Capabilities$Builder", b"build",
  b"()Landroidx/wear/protolayout/DeviceParametersBuilders$Capabilities;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.Capabilities.Builder#build()>
pub fn DeviceParametersBuilders_Capabilities_Builder::build(
  self : DeviceParametersBuilders_Capabilities_Builder,
) -> DeviceParametersBuilders_Capabilities {
  let value = m_device_parameters_builders_capabilities_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_Capabilities::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DeviceParametersBuilders_Capabilities::from_jobject(obj)
  }
}

///|
let m_device_parameters_builders_capabilities_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$Capabilities$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.Capabilities.Builder#Builder()>
pub fn DeviceParametersBuilders_Capabilities_Builder::new() -> DeviceParametersBuilders_Capabilities_Builder {
  let made = m_device_parameters_builders_capabilities_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DeviceParametersBuilders_Capabilities_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_Capabilities_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_device_parameters_builders_capabilities_builder__set_minimum_freshness_limit_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$Capabilities$Builder", b"setMinimumFreshnessLimitMillis",
  b"(J)Landroidx/wear/protolayout/DeviceParametersBuilders$Capabilities$Builder;",
  false,
)

///|
/// Sets current minimum freshness limit in milliseconds for a layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.Capabilities.Builder#setMinimumFreshnessLimitMillis(long)>
pub fn DeviceParametersBuilders_Capabilities_Builder::set_minimum_freshness_limit_millis(
  self : DeviceParametersBuilders_Capabilities_Builder,
  minimum_freshness_limit_millis : Int64,
) -> DeviceParametersBuilders_Capabilities_Builder {
  let value = m_device_parameters_builders_capabilities_builder__set_minimum_freshness_limit_millis.invoke_obj_i64(
    self.0,
    minimum_freshness_limit_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_Capabilities_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DeviceParametersBuilders_Capabilities_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DeviceParametersBuilders_Capabilities_Builder::cast(
  obj : T,
) -> DeviceParametersBuilders_Capabilities_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
