///|
/// java: androidx.wear.protolayout.proto.DeviceParametersProto$DeviceParametersOrBuilder
/// shell: name only
pub struct DeviceParametersProto_DeviceParametersOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_DeviceParametersOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_DeviceParametersOrBuilder with fn from_jobject(
  obj,
) {
  DeviceParametersProto_DeviceParametersOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_DeviceParametersOrBuilder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DeviceParametersProto$DeviceParametersOrBuilder",
  )
}

///|
pub impl Eq for DeviceParametersProto_DeviceParametersOrBuilder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersProto_DeviceParametersOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersProto_DeviceParametersOrBuilder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersProto_DeviceParametersOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersProto_DeviceParametersOrBuilder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DeviceParametersProto_DeviceParametersOrBuilder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DeviceParametersProto_DeviceParametersOrBuilder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DeviceParametersProto_DeviceParametersOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceParametersProto_DeviceParametersOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersProto_DeviceParametersOrBuilder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDeviceParametersProto_DeviceParametersOrBuilder {
  fn as_device_parameters_proto_device_parameters_or_builder(Self) -> DeviceParametersProto_DeviceParametersOrBuilder
}

///|
pub impl IsDeviceParametersProto_DeviceParametersOrBuilder for DeviceParametersProto_DeviceParametersOrBuilder with fn as_device_parameters_proto_device_parameters_or_builder(
  self,
) {
  self
}

///|
pub extend DeviceParametersProto_DeviceParametersOrBuilder with IsDeviceParametersProto_DeviceParametersOrBuilder::{
  as_device_parameters_proto_device_parameters_or_builder,
}
