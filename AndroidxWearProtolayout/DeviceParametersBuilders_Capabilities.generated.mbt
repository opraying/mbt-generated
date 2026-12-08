///|
/// `Capabilities` describing the features that the renderer supports.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.Capabilities>
/// java: androidx.wear.protolayout.DeviceParametersBuilders$Capabilities
pub struct DeviceParametersBuilders_Capabilities(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_Capabilities with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_Capabilities with fn from_jobject(
  obj,
) {
  DeviceParametersBuilders_Capabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_Capabilities with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DeviceParametersBuilders$Capabilities")
}

///|
pub impl Eq for DeviceParametersBuilders_Capabilities with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersBuilders_Capabilities with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersBuilders_Capabilities with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersBuilders_Capabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersBuilders_Capabilities with Eq::{equal, not_equal}

///|
pub extend DeviceParametersBuilders_Capabilities with Hash::{hash_combine, hash}

///|
pub extend DeviceParametersBuilders_Capabilities with Show::{output, to_string}

///|
pub impl @debug.Debug for DeviceParametersBuilders_Capabilities with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceParametersBuilders_Capabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersBuilders_Capabilities with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeviceParametersBuilders_Capabilities {
  fn as_device_parameters_builders_capabilities(Self) -> DeviceParametersBuilders_Capabilities
}

///|
pub impl IsDeviceParametersBuilders_Capabilities for DeviceParametersBuilders_Capabilities with fn as_device_parameters_builders_capabilities(
  self,
) {
  self
}

///|
pub extend DeviceParametersBuilders_Capabilities with IsDeviceParametersBuilders_Capabilities::{
  as_device_parameters_builders_capabilities,
}

///|
pub impl @JavaLang.IsObject for DeviceParametersBuilders_Capabilities with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeviceParametersBuilders_Capabilities with @JavaLang.IsObject::{
  as_object,
}

///|
let m_device_parameters_builders_capabilities__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$Capabilities", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/DeviceParametersProto$Capabilities;)Landroidx/wear/protolayout/DeviceParametersBuilders$Capabilities;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.Capabilities#fromProto(androidx.wear.protolayout.proto.DeviceParametersProto.Capabilities)>
pub fn[T : @AndroidxWearProtolayoutProto.IsDeviceParametersProto_Capabilities] DeviceParametersBuilders_Capabilities::from_proto(
  proto : T,
) -> DeviceParametersBuilders_Capabilities {
  let value = m_device_parameters_builders_capabilities__from_proto.invoke_static_obj_obj(
    proto.as_device_parameters_proto_capabilities().as_jobject(),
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
let m_device_parameters_builders_capabilities__minimum_freshness_limit_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$Capabilities", b"getMinimumFreshnessLimitMillis",
  b"()J", false,
)

///|
/// Gets current minimum freshness limit in milliseconds for a layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.Capabilities#getMinimumFreshnessLimitMillis()>
pub fn DeviceParametersBuilders_Capabilities::minimum_freshness_limit_millis(
  self : DeviceParametersBuilders_Capabilities,
) -> Int64 {
  let value = m_device_parameters_builders_capabilities__minimum_freshness_limit_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_device_parameters_builders_capabilities__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$Capabilities", b"toProto",
  b"()Landroidx/wear/protolayout/proto/DeviceParametersProto$Capabilities;", false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.Capabilities#toProto()>
pub fn DeviceParametersBuilders_Capabilities::to_proto(
  self : DeviceParametersBuilders_Capabilities,
) -> @AndroidxWearProtolayoutProto.DeviceParametersProto_Capabilities {
  let value = m_device_parameters_builders_capabilities__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DeviceParametersProto_Capabilities::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DeviceParametersProto_Capabilities::from_jobject(
        obj,
      )
  }
}

///|
let m_device_parameters_builders_capabilities__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$Capabilities", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.Capabilities#toString()>
pub fn DeviceParametersBuilders_Capabilities::to_string_(
  self : DeviceParametersBuilders_Capabilities,
) -> String {
  let value = m_device_parameters_builders_capabilities__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] DeviceParametersBuilders_Capabilities::cast(
  obj : T,
) -> DeviceParametersBuilders_Capabilities? {
  @JniRuntime.cast(obj.as_jobject())
}
