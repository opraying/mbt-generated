///|
/// java: androidx.wear.protolayout.proto.DeviceParametersProto$Capabilities
/// shell: name only
pub struct DeviceParametersProto_Capabilities(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_Capabilities with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_Capabilities with fn from_jobject(
  obj,
) {
  DeviceParametersProto_Capabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_Capabilities with fn static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DeviceParametersProto$Capabilities")
}

///|
pub impl Eq for DeviceParametersProto_Capabilities with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersProto_Capabilities with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersProto_Capabilities with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersProto_Capabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersProto_Capabilities with Eq::{equal, not_equal}

///|
pub extend DeviceParametersProto_Capabilities with Hash::{hash_combine, hash}

///|
pub extend DeviceParametersProto_Capabilities with Show::{output, to_string}

///|
pub impl @debug.Debug for DeviceParametersProto_Capabilities with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceParametersProto_Capabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersProto_Capabilities with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeviceParametersProto_Capabilities {
  fn as_device_parameters_proto_capabilities(Self) -> DeviceParametersProto_Capabilities
}

///|
pub impl IsDeviceParametersProto_Capabilities for DeviceParametersProto_Capabilities with fn as_device_parameters_proto_capabilities(
  self,
) {
  self
}

///|
pub extend DeviceParametersProto_Capabilities with IsDeviceParametersProto_Capabilities::{
  as_device_parameters_proto_capabilities,
}

///|
pub impl IsDeviceParametersProto_CapabilitiesOrBuilder for DeviceParametersProto_Capabilities with fn as_device_parameters_proto_capabilities_or_builder(
  self,
) {
  DeviceParametersProto_CapabilitiesOrBuilder::from_jobject(self.0)
}

///|
pub extend DeviceParametersProto_Capabilities with IsDeviceParametersProto_CapabilitiesOrBuilder::{
  as_device_parameters_proto_capabilities_or_builder,
}
