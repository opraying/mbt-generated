/// java: androidx.wear.protolayout.proto.DeviceParametersProto$DeviceParameters
/// shell: name only
pub struct DeviceParametersProto_DeviceParameters(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DeviceParametersProto_DeviceParameters with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DeviceParametersProto_DeviceParameters with from_jobject(obj) {
  DeviceParametersProto_DeviceParameters(obj)
}

pub impl @JniRuntime.JavaObject for DeviceParametersProto_DeviceParameters with static_class_name() {
  Some(b"androidx/wear/protolayout/proto/DeviceParametersProto$DeviceParameters")
}

pub impl Eq for DeviceParametersProto_DeviceParameters with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DeviceParametersProto_DeviceParameters with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DeviceParametersProto_DeviceParameters with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DeviceParametersProto_DeviceParameters with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DeviceParametersProto_DeviceParameters with Eq::{equal, not_equal}

pub extend DeviceParametersProto_DeviceParameters with Hash::{hash_combine, hash}

pub extend DeviceParametersProto_DeviceParameters with Show::{output, to_string}

pub impl @debug.Debug for DeviceParametersProto_DeviceParameters with to_repr(self) {
  @debug.Repr::opaque_("DeviceParametersProto_DeviceParameters", @debug.Repr::literal(self.0.to_string()))
}

pub extend DeviceParametersProto_DeviceParameters with @debug.Debug::{to_repr}

pub(open) trait IsDeviceParametersProto_DeviceParameters {
  as_device_parameters_proto_device_parameters(Self) -> DeviceParametersProto_DeviceParameters
}

pub impl IsDeviceParametersProto_DeviceParameters for DeviceParametersProto_DeviceParameters with as_device_parameters_proto_device_parameters(self) {
  self
}

pub extend DeviceParametersProto_DeviceParameters with IsDeviceParametersProto_DeviceParameters::{as_device_parameters_proto_device_parameters}

pub impl IsDeviceParametersProto_DeviceParametersOrBuilder for DeviceParametersProto_DeviceParameters with as_device_parameters_proto_device_parameters_or_builder(self) {
  DeviceParametersProto_DeviceParametersOrBuilder::from_jobject(self.0)
}

pub extend DeviceParametersProto_DeviceParameters with IsDeviceParametersProto_DeviceParametersOrBuilder::{as_device_parameters_proto_device_parameters_or_builder}

