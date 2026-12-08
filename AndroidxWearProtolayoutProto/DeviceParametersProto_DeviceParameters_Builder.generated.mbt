///|
/// java: androidx.wear.protolayout.proto.DeviceParametersProto$DeviceParameters$Builder
/// shell: name only
pub struct DeviceParametersProto_DeviceParameters_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_DeviceParameters_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_DeviceParameters_Builder with fn from_jobject(
  obj,
) {
  DeviceParametersProto_DeviceParameters_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersProto_DeviceParameters_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/proto/DeviceParametersProto$DeviceParameters$Builder",
  )
}

///|
pub impl Eq for DeviceParametersProto_DeviceParameters_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersProto_DeviceParameters_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersProto_DeviceParameters_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersProto_DeviceParameters_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersProto_DeviceParameters_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DeviceParametersProto_DeviceParameters_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DeviceParametersProto_DeviceParameters_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DeviceParametersProto_DeviceParameters_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceParametersProto_DeviceParameters_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersProto_DeviceParameters_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDeviceParametersProto_DeviceParameters_Builder {
  fn as_device_parameters_proto_device_parameters_builder(Self) -> DeviceParametersProto_DeviceParameters_Builder
}

///|
pub impl IsDeviceParametersProto_DeviceParameters_Builder for DeviceParametersProto_DeviceParameters_Builder with fn as_device_parameters_proto_device_parameters_builder(
  self,
) {
  self
}

///|
pub extend DeviceParametersProto_DeviceParameters_Builder with IsDeviceParametersProto_DeviceParameters_Builder::{
  as_device_parameters_proto_device_parameters_builder,
}

///|
pub impl IsDeviceParametersProto_DeviceParametersOrBuilder for DeviceParametersProto_DeviceParameters_Builder with fn as_device_parameters_proto_device_parameters_or_builder(
  self,
) {
  DeviceParametersProto_DeviceParametersOrBuilder::from_jobject(self.0)
}

///|
pub extend DeviceParametersProto_DeviceParameters_Builder with IsDeviceParametersProto_DeviceParametersOrBuilder::{
  as_device_parameters_proto_device_parameters_or_builder,
}
