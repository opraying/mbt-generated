///|
/// java: android.hardware.display.DeviceProductInfo
/// shell: name only
pub struct DeviceProductInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeviceProductInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceProductInfo with fn from_jobject(obj) {
  DeviceProductInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceProductInfo with fn static_class_name() {
  Some(b"android/hardware/display/DeviceProductInfo")
}

///|
pub impl Eq for DeviceProductInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceProductInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceProductInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceProductInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceProductInfo with Eq::{equal, not_equal}

///|
pub extend DeviceProductInfo with Hash::{hash_combine, hash}

///|
pub extend DeviceProductInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for DeviceProductInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DeviceProductInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceProductInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeviceProductInfo {
  fn as_device_product_info(Self) -> DeviceProductInfo
}

///|
pub impl IsDeviceProductInfo for DeviceProductInfo with fn as_device_product_info(
  self,
) {
  self
}

///|
pub extend DeviceProductInfo with IsDeviceProductInfo::{as_device_product_info}
