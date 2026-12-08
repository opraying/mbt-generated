///|
/// java: androidx.wear.protolayout.proto.DeviceParametersProto$CapabilitiesOrBuilder
/// shell: name only
pub struct DeviceParametersProto_CapabilitiesOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_CapabilitiesOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_CapabilitiesOrBuilder with fn from_jobject(
  obj,
) {
  DeviceParametersProto_CapabilitiesOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_CapabilitiesOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DeviceParametersProto$CapabilitiesOrBuilder",
  )
}

///|
pub impl Eq for DeviceParametersProto_CapabilitiesOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersProto_CapabilitiesOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersProto_CapabilitiesOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersProto_CapabilitiesOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersProto_CapabilitiesOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DeviceParametersProto_CapabilitiesOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DeviceParametersProto_CapabilitiesOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DeviceParametersProto_CapabilitiesOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceParametersProto_CapabilitiesOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersProto_CapabilitiesOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDeviceParametersProto_CapabilitiesOrBuilder {
  fn as_device_parameters_proto_capabilities_or_builder(Self) -> DeviceParametersProto_CapabilitiesOrBuilder
}

///|
pub impl IsDeviceParametersProto_CapabilitiesOrBuilder for DeviceParametersProto_CapabilitiesOrBuilder with fn as_device_parameters_proto_capabilities_or_builder(
  self,
) {
  self
}

///|
pub extend DeviceParametersProto_CapabilitiesOrBuilder with IsDeviceParametersProto_CapabilitiesOrBuilder::{
  as_device_parameters_proto_capabilities_or_builder,
}
